import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../providers/filevia_provider.dart';
import '../widgets/file_tile.dart';
import 'gov_doc_detail_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key, required this.provider});

  final FileviaProvider provider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    final bookmarkedDocs = provider.bookmarkedGovDocs;
    final savedFiles = provider.starredFiles;
    final isEmpty = bookmarkedDocs.isEmpty && savedFiles.isEmpty;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Text(
                'Saved & Bookmarks',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                'All bookmarked government documents and starred files, saved permanently on your device.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              if (isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.bookmark_border_rounded,
                          size: 52,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text('No saved items yet', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          'Tap the bookmark icon on any government document or the star icon on any file to save it here.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                if (bookmarkedDocs.isNotEmpty) ...[
                  Text(
                    'Bookmarked Documents (${bookmarkedDocs.length})',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  ...bookmarkedDocs.map(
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
                        trailing: IconButton(
                          tooltip: 'Remove bookmark',
                          icon: const Icon(Icons.bookmark_remove_outlined),
                          onPressed: () {
                            provider.toggleGovDocBookmark(doc.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Removed "${doc.title}" from Saved')),
                            );
                          },
                        ),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => GovDocDetailScreen(
                              category: doc,
                              provider: provider,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                if (savedFiles.isNotEmpty) ...[
                  Text(
                    'Starred Files (${savedFiles.length})',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  ...savedFiles.map(
                    (file) => FileTile(
                      file: file,
                      onToggleStar: () => provider.toggleStar(file.id),
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
