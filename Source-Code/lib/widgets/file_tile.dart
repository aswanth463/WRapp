import 'package:material_ui/material_ui.dart';

import '../models/file_item.dart';
import '../utils/formatters.dart';

class FileTile extends StatelessWidget {
  const FileTile({
    super.key,
    required this.file,
    required this.onToggleStar,
    this.onDelete,
  });

  final FileItem file;
  final VoidCallback onToggleStar;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = file.category.accentColor;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(file.category.icon, color: accent),
        ),
        title: Text(
          file.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${file.path}  •  ${Formatters.fileSize(file.sizeBytes)}  •  ${Formatters.relativeTime(file.modifiedAt)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: file.isStarred ? 'Remove star' : 'Star file',
              onPressed: onToggleStar,
              icon: Icon(
                file.isStarred ? Icons.star_rounded : Icons.star_outline_rounded,
                color: file.isStarred ? Colors.amber.shade700 : null,
              ),
            ),
            if (onDelete != null)
              IconButton(
                tooltip: 'Delete file',
                onPressed: onDelete,
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: theme.colorScheme.error,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
