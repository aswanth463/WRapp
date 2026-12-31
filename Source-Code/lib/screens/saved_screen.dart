import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../providers/filevia_provider.dart';
import '../widgets/file_tile.dart';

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
    final saved = provider.starredFiles;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Text(
                'Saved Documents',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                'Quick access to your starred and most important files.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              if (saved.isEmpty)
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
                        Text('No saved documents yet', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          'Tap the star icon on any file to save it here.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...saved.map(
                  (file) => FileTile(
                    file: file,
                    onToggleStar: () => provider.toggleStar(file.id),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
