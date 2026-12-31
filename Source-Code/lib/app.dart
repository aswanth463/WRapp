import 'package:material_ui/material_ui.dart';

import 'core/constants.dart';
import 'providers/filevia_provider.dart';
import 'screens/files_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/search_screen.dart';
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

  void _selectTab(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
    }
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
    // 0: Home, 1: Documents, 2: Search, 3: Saved, 4: Profile
    final destinations = <Widget>[
      HomeScreen(
        provider: _provider,
        onOpenCategory: (category) {
          _provider.selectCategory(category);
          _selectTab(1);
        },
        onOpenFiles: () => _selectTab(1),
        onOpenActivity: () => _selectTab(3),
        onOpenSettings: () => _selectTab(4),
      ),
      FilesScreen(provider: _provider),
      SearchScreen(provider: _provider),
      SavedScreen(provider: _provider),
      ProfileScreen(provider: _provider),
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
                  onDestinationSelected: _selectTab,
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
                      label: Text('Documents'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.search_outlined),
                      selectedIcon: Icon(Icons.search_rounded),
                      label: Text('Search'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.bookmark_border_rounded),
                      selectedIcon: Icon(Icons.bookmark_rounded),
                      label: Text('Saved'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person_outline_rounded),
                      selectedIcon: Icon(Icons.person_rounded),
                      label: Text('Profile'),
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
            onDestinationSelected: _selectTab,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.folder_outlined),
                selectedIcon: Icon(Icons.folder_rounded),
                label: 'Documents',
              ),
              NavigationDestination(
                icon: Icon(Icons.search_outlined),
                selectedIcon: Icon(Icons.search_rounded),
                label: 'Search',
              ),
              NavigationDestination(
                icon: Icon(Icons.bookmark_border_rounded),
                selectedIcon: Icon(Icons.bookmark_rounded),
                label: 'Saved',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile',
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
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: TextScaler.linear(_provider.textScale),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: _buildHome(),
          ),
        );
      },
    );
  }
}
