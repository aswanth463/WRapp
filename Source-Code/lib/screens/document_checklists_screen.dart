import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants.dart';
import '../models/gov_doc_category.dart';

class DocumentChecklistsScreen extends StatefulWidget {
  const DocumentChecklistsScreen({super.key});

  @override
  State<DocumentChecklistsScreen> createState() =>
      _DocumentChecklistsScreenState();
}

class _DocumentChecklistsScreenState extends State<DocumentChecklistsScreen> {
  static const String _prefsKey = 'filevia_completed_checklists';
  final Set<String> _completedItems = <String>{};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  String _itemKey(String docId, int index) => '${docId}_$index';

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey) ?? const [];
    if (!mounted) return;
    setState(() {
      _completedItems
        ..clear()
        ..addAll(saved);
      _loading = false;
    });
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, _completedItems.toList());
  }

  void _toggleItem(String docId, int index) {
    final key = _itemKey(docId, index);
    setState(() {
      if (_completedItems.contains(key)) {
        _completedItems.remove(key);
      } else {
        _completedItems.add(key);
      }
    });
    _saveProgress();
  }

  void _resetCategory(GovDocCategory category) {
    setState(() {
      for (var i = 0; i < category.requiredDocs.length; i++) {
        _completedItems.remove(_itemKey(category.id, i));
      }
    });
    _saveProgress();
  }

  int _completedCountFor(GovDocCategory category) {
    var count = 0;
    for (var i = 0; i < category.requiredDocs.length; i++) {
      if (_completedItems.contains(_itemKey(category.id, i))) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Checklists'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: ListView(
                  padding: EdgeInsets.all(padding),
                  children: [
                    Text(
                      'Check off required documents as you prepare them. Your progress is saved automatically on this device.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...GovDocCategory.all.map((category) {
                      final total = category.requiredDocs.length;
                      final done = _completedCountFor(category);
                      final ratio = total == 0 ? 0.0 : done / total;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        clipBehavior: Clip.antiAlias,
                        child: ExpansionTile(
                          leading: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: category.color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(category.icon, color: category.color),
                          ),
                          title: Text(
                            category.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text('$done of $total completed'),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: ratio,
                                  minHeight: 6,
                                  color: category.color,
                                ),
                              ),
                            ],
                          ),
                          children: [
                            ...List.generate(total, (index) {
                              final checked = _completedItems
                                  .contains(_itemKey(category.id, index));
                              return CheckboxListTile(
                                value: checked,
                                onChanged: (_) => _toggleItem(category.id, index),
                                title: Text(
                                  category.requiredDocs[index],
                                  style: TextStyle(
                                    decoration: checked
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              );
                            }),
                            if (done > 0)
                              Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 12, bottom: 8),
                                  child: TextButton.icon(
                                    onPressed: () => _resetCategory(category),
                                    icon: const Icon(Icons.refresh_rounded, size: 18),
                                    label: const Text('Reset checklist'),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
    );
  }
}
