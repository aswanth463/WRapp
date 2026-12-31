import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../providers/filevia_provider.dart';
import '../utils/formatters.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key, required this.provider});

  final FileviaProvider provider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;
    final items = provider.activity;

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Text(
                'Activity',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                'Recent actions across your Filevia workspace.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              if (items.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: Text('No recent activity yet.')),
                  ),
                )
              else
                ...items.map(
                  (entry) => Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Icon(
                          Icons.history_rounded,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                      title: Text(
                        entry.fileName,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text('${entry.action} • ${Formatters.relativeTime(entry.timestamp)}'),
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
