import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../providers/filevia_provider.dart';

class NamingHistoryScreen extends StatelessWidget {
  const NamingHistoryScreen({
    super.key,
    required this.provider,
    this.onReuse,
  });

  final FileviaProvider provider;
  final ValueChanged<String>? onReuse;

  Future<void> _copy(BuildContext context, String name) async {
    await Clipboard.setData(ClipboardData(text: name));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied: $name')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    return ListenableBuilder(
      listenable: provider,
      builder: (context, _) {
        final history = provider.namingHistory;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Filename History'),
            actions: [
              if (history.isNotEmpty)
                IconButton(
                  tooltip: 'Clear all history',
                  icon: const Icon(Icons.delete_sweep_outlined),
                  onPressed: () {
                    provider.clearNamingHistory();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Filename history cleared')),
                    );
                  },
                ),
            ],
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: history.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.history_rounded,
                              size: 56,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'No filename history yet',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Copy or save a generated filename in the Naming Helper to see it here.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.all(padding),
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final name = history[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: theme.colorScheme.primaryContainer,
                              child: Icon(
                                Icons.description_outlined,
                                color: theme.colorScheme.onPrimaryContainer,
                              ),
                            ),
                            title: Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: const Text('Tap copy to reuse this filename'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Copy & reuse',
                                  icon: const Icon(Icons.copy_rounded),
                                  onPressed: () {
                                    _copy(context, name);
                                    onReuse?.call(name);
                                  },
                                ),
                                IconButton(
                                  tooltip: 'Delete entry',
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    color: theme.colorScheme.error,
                                  ),
                                  onPressed: () => provider.removeNamingHistory(name),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        );
      },
    );
  }
}
