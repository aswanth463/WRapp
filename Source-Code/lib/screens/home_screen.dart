import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/file_item.dart';
import '../models/gov_doc_category.dart';
import '../providers/filevia_provider.dart';
import '../utils/formatters.dart';
import '../widgets/category_card.dart';
import '../widgets/file_tile.dart';
import 'document_checklists_screen.dart';
import 'gov_doc_compare_screen.dart';
import 'gov_doc_detail_screen.dart';
import 'gov_services_screen.dart';
import 'naming_helper_screen.dart';
import 'procedure_guides_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.provider,
    required this.onOpenCategory,
    required this.onOpenFiles,
    required this.onOpenActivity,
    required this.onOpenSettings,
  });

  final FileviaProvider provider;
  final ValueChanged<FileCategory> onOpenCategory;
  final VoidCallback onOpenFiles;
  final VoidCallback onOpenActivity;
  final VoidCallback onOpenSettings;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _runSearch(String query) {
    widget.provider.selectCategory(null);
    widget.provider.setSearchQuery(query);
    widget.onOpenFiles();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = widget.provider;
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;
    final crossAxisCount = width >= AppConstants.mediumBreakpoint
        ? 4
        : width >= AppConstants.compactBreakpoint
            ? 3
            : 2;

    final popularDocs = provider.starredFiles.isNotEmpty
        ? provider.starredFiles
        : provider.recentFiles.take(3).toList();

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              // Welcome header
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome to ${AppConstants.appName}',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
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
                  IconButton.filledTonal(
                    tooltip: 'Settings',
                    onPressed: widget.onOpenSettings,
                    icon: const Icon(Icons.settings_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Search bar
              TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                onSubmitted: _runSearch,
                decoration: InputDecoration(
                  hintText: 'Search documents, IDs, or folders...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: IconButton(
                    tooltip: 'Search',
                    icon: const Icon(Icons.arrow_forward_rounded),
                    onPressed: () => _runSearch(_searchController.text),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Storage summary card
              _StorageSummaryCard(
                totalFiles: provider.allFiles.length,
                starredCount: provider.starredFiles.length,
                totalBytes: provider.totalStorageBytes,
              ),
              const SizedBox(height: 24),

              // Useful shortcuts
              Text(
                'Quick Shortcuts',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _ShortcutTile(
                      icon: Icons.folder_open_rounded,
                      label: 'All Files',
                      color: const Color(0xFF2563EB),
                      onTap: () {
                        provider.selectCategory(null);
                        provider.setSearchQuery('');
                        widget.onOpenFiles();
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ShortcutTile(
                      icon: Icons.drive_file_rename_outline_rounded,
                      label: 'Name Tool',
                      color: const Color(0xFF7C3AED),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => NamingHelperScreen(provider: provider),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ShortcutTile(
                      icon: Icons.checklist_rounded,
                      label: 'Checklists',
                      color: Colors.amber.shade700,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const DocumentChecklistsScreen(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ShortcutTile(
                      icon: Icons.history_rounded,
                      label: 'Activity',
                      color: const Color(0xFF0EA5E9),
                      onTap: widget.onOpenActivity,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ShortcutTile(
                      icon: Icons.public_rounded,
                      label: 'Services',
                      color: const Color(0xFF059669),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const GovServicesScreen(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Government document categories
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Government Documents',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton.icon(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ProcedureGuidesScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.menu_book_outlined, size: 18),
                        label: const Text('Guides'),
                      ),
                      TextButton.icon(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const GovDocCompareScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.compare_arrows_rounded, size: 18),
                        label: const Text('Compare'),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: GovDocCategory.all.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.35,
                ),
                itemBuilder: (context, index) {
                  final govCat = GovDocCategory.all[index];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => GovDocDetailScreen(
                            category: govCat,
                            provider: provider,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: govCat.color.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(govCat.icon, color: govCat.color),
                            ),
                            Text(
                              govCat.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Document categories
              Text(
                'Document Categories',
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
                    onTap: () => widget.onOpenCategory(category),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Popular documents
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular Documents',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  TextButton(
                    onPressed: widget.onOpenFiles,
                    child: const Text('View all'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ...popularDocs.map(
                (file) => FileTile(
                  file: file,
                  onToggleStar: () => provider.toggleStar(file.id),
                ),
              ),
              const SizedBox(height: 16),

              // Recent files
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Files',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  TextButton(
                    onPressed: widget.onOpenActivity,
                    child: const Text('Activity'),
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

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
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
    const capacityBytes = 512 * 1024 * 1024;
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
