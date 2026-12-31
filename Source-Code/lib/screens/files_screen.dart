import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/file_item.dart';
import '../providers/filevia_provider.dart';
import '../widgets/file_tile.dart';

class FilesScreen extends StatelessWidget {
  const FilesScreen({super.key, required this.provider});

  final FileviaProvider provider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;
    final files = provider.filteredFiles;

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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Files',
                          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        FilledButton.icon(
                          onPressed: () => _showAddFileDialog(context),
                          icon: const Icon(Icons.add_rounded),
                          label: const Text('Add File'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      onChanged: provider.setSearchQuery,
                      decoration: const InputDecoration(
                        hintText: 'Search files or folders...',
                        prefixIcon: Icon(Icons.search_rounded),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            label: const Text('All'),
                            selected: provider.selectedCategory == null,
                            onSelected: (_) => provider.selectCategory(null),
                          ),
                          const SizedBox(width: 8),
                          ...FileCategory.values.map(
                            (category) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(category.label),
                                selected: provider.selectedCategory == category,
                                onSelected: (_) => provider.selectCategory(
                                  provider.selectedCategory == category ? null : category,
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
                child: files.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.folder_off_outlined,
                              size: 56,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'No matching files found',
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try another search term or category filter.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.fromLTRB(padding, 0, padding, padding),
                        itemCount: files.length,
                        itemBuilder: (context, index) {
                          final file = files[index];
                          return FileTile(
                            file: file,
                            onToggleStar: () => provider.toggleStar(file.id),
                            onDelete: () => provider.deleteFile(file.id),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showAddFileDialog(BuildContext context) async {
    final nameController = TextEditingController();
    final pathController = TextEditingController(text: '/Documents');
    var selectedCategory = FileCategory.documents;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Add File Record'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    autofocus: true,
                    decoration: const InputDecoration(
                      labelText: 'File name',
                      hintText: 'e.g., Invoice_2026.pdf',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: pathController,
                    decoration: const InputDecoration(
                      labelText: 'Folder path',
                      hintText: '/Documents/Work',
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<FileCategory>(
                    initialValue: selectedCategory,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: FileCategory.values
                        .map(
                          (cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat.label),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => selectedCategory = value);
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    if (name.isEmpty) return;
                    provider.addFile(
                      name: name,
                      category: selectedCategory,
                      path: pathController.text,
                    );
                    Navigator.of(dialogContext).pop();
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
