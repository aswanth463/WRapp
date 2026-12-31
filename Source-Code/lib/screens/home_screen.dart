import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/file_item.dart';
import '../providers/filevia_provider.dart';
import '../utils/formatters.dart';
import '../widgets/category_card.dart';
import '../widgets/file_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.provider,
    required this.onOpenCategory,
    required this.onOpenFiles,
  });

  final FileviaProvider provider;
  final ValueChanged<FileCategory> onOpenCategory;
  final VoidCallback onOpenFiles;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;
    final crossAxisCount = width >= AppConstants.mediumBreakpoint
        ? 4
        : width >= AppConstants.compactBreakpoint
            ? 3
            : 2;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConstants.appName,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppConstants.appTagline,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: onOpenFiles,
                    icon: const Icon(Icons.search_rounded),
                    label: const Text('Browse'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _StorageSummaryCard(
                totalFiles: provider.allFiles.length,
                starredCount: provider.starredFiles.length,
                totalBytes: provider.totalStorageBytes,
              ),
              const SizedBox(height: 24),
              Text(
                'Categories',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: FileCategory.values.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.25,
                ),
                itemBuilder: (context, index) {
                  final category = FileCategory.values[index];
                  return CategoryCard(
                    category: category,
                    fileCount: provider.countByCategory(category),
                    totalBytes: provider.bytesByCategory(category),
                    onTap: () => onOpenCategory(category),
                  );
                },
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Files',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  TextButton(
                    onPressed: onOpenFiles,
                    child: const Text('View all'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ...provider.recentFiles.map(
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

class _StorageSummaryCard extends StatelessWidget {
  const _StorageSummaryCard({
    required this.totalFiles,
    required this.starredCount,
    required this.totalBytes,
  });

  final int totalFiles;
  final int starredCount;
  final int totalBytes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    const capacityBytes = 512 * 1024 * 1024; // 512 MB sample quota
    final ratio = (totalBytes / capacityBytes).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.primary, colors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Workspace Storage',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Icon(Icons.cloud_done_outlined, color: Colors.white),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${Formatters.fileSize(totalBytes)} used of 512 MB',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 20,
            runSpacing: 8,
            children: [
              _SummaryStat(label: 'Total files', value: '$totalFiles'),
              _SummaryStat(label: 'Starred', value: '$starredCount'),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: Colors.white.withValues(alpha: 0.85),
          ),
        ),
      ],
    );
  }
}
