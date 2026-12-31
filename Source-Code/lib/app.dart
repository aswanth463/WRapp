import 'package:material_ui/material_ui.dart';

import 'core/constants.dart';
import 'providers/filevia_provider.dart';
import 'screens/activity_screen.dart';
import 'screens/files_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

enum _AppStage { splash, onboarding, main }

class FileviaApp extends StatefulWidget {
  const FileviaApp({super.key, this.initialShowSplash = true});

  final bool initialShowSplash;

  @override
  State<FileviaApp> createState() => _FileviaAppState();
}

class _FileviaAppState extends State<FileviaApp> {
  final FileviaProvider _provider = FileviaProvider();
  late _AppStage _stage =
      widget.initialShowSplash ? _AppStage.splash : _AppStage.main;
  int _selectedIndex = 0;

  @override
  void dispose() {
    _provider.dispose();
    super.dispose();
  }

  Widget _buildHome() {
    switch (_stage) {
      case _AppStage.splash:
        return SplashScreen(
          onFinished: () => setState(() => _stage = _AppStage.onboarding),
        );
      case _AppStage.onboarding:
        return OnboardingScreen(
          onComplete: () => setState(() => _stage = _AppStage.main),
        );
      case _AppStage.main:
        return _buildMainShell();
    }
  }

  Widget _buildMainShell() {
    final destinations = <Widget>[
      HomeScreen(
        provider: _provider,
        onOpenCategory: (category) {
          _provider.selectCategory(category);
          setState(() => _selectedIndex = 1);
        },
        onOpenFiles: () => setState(() => _selectedIndex = 1),
        onOpenActivity: () => setState(() => _selectedIndex = 2),
        onOpenSettings: () => setState(() => _selectedIndex = 3),
      ),
      FilesScreen(provider: _provider),
      ActivityScreen(provider: _provider),
      SettingsScreen(provider: _provider),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= AppConstants.compactBreakpoint;
        final isDesktop = constraints.maxWidth >= AppConstants.mediumBreakpoint;

        if (isWide) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  extended: isDesktop,
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedIndex = index),
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Icon(
                      Icons.folder_copy_rounded,
                      size: 28,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.folder_outlined),
                      selectedIcon: Icon(Icons.folder_rounded),
                      label: Text('Files'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.history_outlined),
                      selectedIcon: Icon(Icons.history_rounded),
                      label: Text('Activity'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings_rounded),
                      label: Text('Settings'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: destinations,
                  ),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          body: IndexedStack(index: _selectedIndex, children: destinations),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) =>
                setState(() => _selectedIndex = index),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.folder_outlined),
                selectedIcon: Icon(Icons.folder_rounded),
                label: 'Files',
              ),
              NavigationDestination(
                icon: Icon(Icons.history_outlined),
                selectedIcon: Icon(Icons.history_rounded),
                label: 'Activity',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings_rounded),
                label: 'Settings',
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _provider.themeMode,
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: _buildHome(),
          ),
        );
      },
    );
  }
}
