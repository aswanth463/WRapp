import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/file_item.dart';
import '../models/gov_doc_category.dart';
import '../providers/filevia_provider.dart';
import '../widgets/file_tile.dart';
import 'gov_doc_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.provider});

  final FileviaProvider provider;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  FileCategory? _filter;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<GovDocCategory> _matchingGovDocs(String normalized) {
    if (normalized.isEmpty) return GovDocCategory.all;
    return GovDocCategory.all.where((doc) {
      final haystack = [
        doc.title,
        doc.shortDescription,
        doc.authority,
        doc.namingExample,
        ...doc.requiredDocs,
        ...doc.tips,
      ].join(' ').toLowerCase();
      return haystack.contains(normalized);
    }).toList();
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _query = '';
      _filter = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    final normalized = _query.trim().toLowerCase();
    final govResults = _matchingGovDocs(normalized);
    final fileResults = widget.provider.allFiles.where((file) {
      final matchesCat = _filter == null || file.category == _filter;
      final matchesText = normalized.isEmpty ||
          file.name.toLowerCase().contains(normalized) ||
          file.path.toLowerCase().contains(normalized) ||
          file.category.label.toLowerCase().contains(normalized);
      return matchesCat && matchesText;
    }).toList();

    final hasNoResults = govResults.isEmpty && fileResults.isEmpty;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(padding, padding, padding, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Search Documents',
                      style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _controller,
                      onChanged: (value) => setState(() => _query = value),
                      decoration: InputDecoration(
                        hintText: 'Search by name, category, or keyword...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _query.isNotEmpty
                            ? IconButton(
                                tooltip: 'Clear search',
                                icon: const Icon(Icons.close_rounded),
                                onPressed: _clearSearch,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            label: const Text('All'),
                            selected: _filter == null,
                            onSelected: (_) => setState(() => _filter = null),
                          ),
                          const SizedBox(width: 8),
                          ...FileCategory.values.map(
                            (category) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(category.label),
                                selected: _filter == category,
                                onSelected: (_) => setState(
                                  () => _filter = _filter == category ? null : category,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: hasNoResults
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 60,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No results found for "$_query"',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Try searching for Aadhaar, PAN, Passport, Voter ID, Driving Licence, or a certificate name.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 16),
                              FilledButton.tonalIcon(
                                onPressed: _clearSearch,
                                icon: const Icon(Icons.refresh_rounded),
                                label: const Text('Clear Search'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView(
                        padding: EdgeInsets.fromLTRB(padding, 0, padding, padding),
                        children: [
                          if (govResults.isNotEmpty) ...[
                            Text(
                              'Government Documents (${govResults.length})',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...govResults.map(
                              (doc) => Card(
                                margin: const EdgeInsets.only(bottom: 10),
                                child: ListTile(
                                  leading: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: doc.color.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(doc.icon, color: doc.color),
                                  ),
                                  title: Text(
                                    doc.title,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  subtitle: Text(
                                    doc.shortDescription,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: const Icon(Icons.chevron_right_rounded),
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => GovDocDetailScreen(
                                        category: doc,
                                        provider: widget.provider,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                          if (fileResults.isNotEmpty) ...[
                            Text(
                              'Your Files (${fileResults.length})',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...fileResults.map(
                              (file) => FileTile(
                                file: file,
                                onToggleStar: () => widget.provider.toggleStar(file.id),
                              ),
                            ),
                          ],
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
