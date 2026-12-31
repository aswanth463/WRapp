import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../providers/filevia_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.provider});

  final FileviaProvider provider;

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
        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: ListView(
                padding: EdgeInsets.all(padding),
                children: [
                  // Theme mode
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Theme Mode',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SegmentedButton<ThemeMode>(
                            segments: const [
                              ButtonSegment(
                                value: ThemeMode.system,
                                icon: Icon(Icons.brightness_auto_outlined),
                                label: Text('System'),
                              ),
                              ButtonSegment(
                                value: ThemeMode.light,
                                icon: Icon(Icons.light_mode_outlined),
                                label: Text('Light'),
                              ),
                              ButtonSegment(
                                value: ThemeMode.dark,
                                icon: Icon(Icons.dark_mode_outlined),
                                label: Text('Dark'),
                              ),
                            ],
                            selected: {provider.themeMode},
                            onSelectionChanged: (selection) {
                              provider.setThemeMode(selection.first);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Text size
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Text Size',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '${(provider.textScale * 100).round()}%',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Slider(
                            value: provider.textScale,
                            min: 0.85,
                            max: 1.3,
                            divisions: 3,
                            label: '${(provider.textScale * 100).round()}%',
                            onChanged: (value) => provider.setTextScale(value),
                          ),
                          Text(
                            'Adjust text size for comfortable reading across all screens.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Notifications & App Preferences
                  Card(
                    child: Column(
                      children: [
                        SwitchListTile(
                          secondary: const Icon(Icons.notifications_outlined),
                          title: const Text('Document Reminders'),
                          subtitle: const Text('Enable alerts for renewals and checklist progress.'),
                          value: provider.notificationsEnabled,
                          onChanged: provider.setNotificationsEnabled,
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          secondary: const Icon(Icons.history_rounded),
                          title: const Text('Auto-Save Filename History'),
                          subtitle: const Text('Remember generated filenames locally for reuse.'),
                          value: provider.autoSaveHistory,
                          onChanged: provider.setAutoSaveHistory,
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          secondary: const Icon(Icons.lightbulb_outline_rounded),
                          title: const Text('Show Beginner Tips'),
                          subtitle: const Text('Display helpful guidance on document detail pages.'),
                          value: provider.showBeginnerTips,
                          onChanged: provider.setShowBeginnerTips,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Persistence note
                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.save_outlined),
                      title: Text('Saved Automatically'),
                      subtitle: Text('All settings are stored permanently on your device.'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
