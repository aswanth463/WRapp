import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/file_item.dart';
import '../models/gov_doc_category.dart';
import '../providers/filevia_provider.dart';

class GovDocDetailScreen extends StatelessWidget {
  const GovDocDetailScreen({
    super.key,
    required this.category,
    this.provider,
  });

  final GovDocCategory category;
  final FileviaProvider? provider;

  Future<void> _copyFilename(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: category.namingExample));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied filename: ${category.namingExample}')),
    );
  }

  Future<void> _copyAllInfo(BuildContext context) async {
    final buffer = StringBuffer()
      ..writeln(category.title)
      ..writeln('Purpose: ${category.shortDescription}')
      ..writeln('Issued By: ${category.authority}')
      ..writeln('Recommended File Name: ${category.namingExample}')
      ..writeln()
      ..writeln('Required Documents:');
    for (final doc in category.requiredDocs) {
      buffer.writeln('- $doc');
    }
    buffer.writeln();
    buffer.writeln('Tips:');
    for (final tip in category.tips) {
      buffer.writeln('- $tip');
    }

    await Clipboard.setData(ClipboardData(text: buffer.toString()));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied full ${category.title} info to clipboard!')),
    );
  }

  void _saveDocument(BuildContext context) {
    final activeProvider = provider;
    if (activeProvider == null) return;
    activeProvider.addFile(
      name: category.namingExample,
      category: FileCategory.documents,
      path: '/Documents/Government/${category.title}',
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved "${category.namingExample}" to Documents')),
    );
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
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(category.title),
        actions: [
          if (provider != null)
            ListenableBuilder(
              listenable: provider!,
              builder: (context, _) {
                final bookmarked = provider!.isGovDocBookmarked(category.id);
                return IconButton(
                  tooltip: bookmarked ? 'Remove bookmark' : 'Bookmark document',
                  icon: Icon(
                    bookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                  ),
                  onPressed: () {
                    provider!.toggleGovDocBookmark(category.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          bookmarked
                              ? 'Removed "${category.title}" from Saved'
                              : 'Bookmarked "${category.title}" in Saved',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          IconButton(
            tooltip: 'Copy filename',
            icon: const Icon(Icons.copy_rounded),
            onPressed: () => _copyFilename(context),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              // Header banner
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: category.color.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: category.color,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(category.icon, size: 32, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            category.title,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            category.shortDescription,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Primary action buttons
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: () => _copyFilename(context),
                    icon: const Icon(Icons.copy_rounded),
                    label: const Text('Copy Filename'),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => _copyAllInfo(context),
                    icon: const Icon(Icons.content_copy_rounded),
                    label: const Text('Copy All Info'),
                  ),
                  if (provider != null)
                    FilledButton.tonalIcon(
                      onPressed: () => _saveDocument(context),
                      icon: const Icon(Icons.save_outlined),
                      label: const Text('Save to Filevia'),
                    ),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Back'),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Document Purpose
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Document Purpose',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category.shortDescription,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.account_balance_rounded, size: 18, color: category.color),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Issued by: ${category.authority}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Recommended file naming
              Card(
                child: ListTile(
                  leading: Icon(Icons.drive_file_rename_outline_rounded, color: category.color),
                  title: const Text('Recommended Naming Format'),
                  subtitle: SelectableText(
                    category.namingExample,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: 'Copy filename',
                    icon: const Icon(Icons.copy_rounded),
                    onPressed: () => _copyFilename(context),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Required Documents
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Required Documents Checklist',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...category.requiredDocs.map(
                        (doc) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 20,
                                color: category.color,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(doc, style: theme.textTheme.bodyMedium),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Important Information / Tips
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Important Information & Tips',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...category.tips.map(
                        (tip) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.lightbulb_outline_rounded,
                                size: 20,
                                color: Colors.amber.shade700,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(tip, style: theme.textTheme.bodyMedium),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
