import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/file_item.dart';
import '../models/gov_doc_category.dart';
import '../services/file_repository.dart';

class FileviaProvider extends ChangeNotifier {
  FileviaProvider({FileRepository? repository}) : _repository = repository ?? FileRepository() {
    _files = _repository.loadInitialFiles();
    _activity = _repository.loadInitialActivity();
    _loadBookmarks();
    _loadNamingHistory();
    _loadSettings();
  }

  static const String _bookmarksPrefsKey = 'filevia_bookmarked_gov_docs';
  static const String _namingHistoryPrefsKey = 'filevia_naming_history';
  static const String _themeModePrefsKey = 'filevia_theme_mode';
  static const String _textScalePrefsKey = 'filevia_text_scale';
  static const String _notificationsPrefsKey = 'filevia_notifications';
  static const String _autoHistoryPrefsKey = 'filevia_auto_history';
  static const String _beginnerTipsPrefsKey = 'filevia_beginner_tips';

  final FileRepository _repository;
  late List<FileItem> _files;
  late List<ActivityEntry> _activity;
  final Set<String> _bookmarkedGovDocIds = <String>{};
  final List<String> _namingHistory = <String>[];
  String _searchQuery = '';
  FileCategory? _selectedCategory;
  ThemeMode _themeMode = ThemeMode.system;
  double _textScale = 1.0;
  bool _notificationsEnabled = true;
  bool _autoSaveHistory = true;
  bool _showBeginnerTips = true;

  double get textScale => _textScale;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get autoSaveHistory => _autoSaveHistory;
  bool get showBeginnerTips => _showBeginnerTips;

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString(_themeModePrefsKey);
    if (savedTheme == 'light') {
      _themeMode = ThemeMode.light;
    } else if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.system;
    }
    _textScale = prefs.getDouble(_textScalePrefsKey) ?? 1.0;
    _notificationsEnabled = prefs.getBool(_notificationsPrefsKey) ?? true;
    _autoSaveHistory = prefs.getBool(_autoHistoryPrefsKey) ?? true;
    _showBeginnerTips = prefs.getBool(_beginnerTipsPrefsKey) ?? true;
    notifyListeners();
  }

  Future<void> setTextScale(double scale) async {
    _textScale = scale;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_textScalePrefsKey, scale);
  }

  Future<void> setNotificationsEnabled(bool value) async {
    _notificationsEnabled = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notificationsPrefsKey, value);
  }

  Future<void> setAutoSaveHistory(bool value) async {
    _autoSaveHistory = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_autoHistoryPrefsKey, value);
  }

  Future<void> setShowBeginnerTips(bool value) async {
    _showBeginnerTips = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_beginnerTipsPrefsKey, value);
  }

  List<String> get namingHistory => List.unmodifiable(_namingHistory);

  Future<void> _loadNamingHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_namingHistoryPrefsKey) ?? const [];
    _namingHistory
      ..clear()
      ..addAll(saved);
    notifyListeners();
  }

  Future<void> _persistNamingHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_namingHistoryPrefsKey, _namingHistory);
  }

  void addNamingHistory(String filename) {
    final clean = filename.trim();
    if (clean.isEmpty) return;
    _namingHistory.remove(clean);
    _namingHistory.insert(0, clean);
    _logActivity('Generated name', clean);
    notifyListeners();
    _persistNamingHistory();
  }

  void removeNamingHistory(String filename) {
    _namingHistory.remove(filename);
    notifyListeners();
    _persistNamingHistory();
  }

  void clearNamingHistory() {
    _namingHistory.clear();
    notifyListeners();
    _persistNamingHistory();
  }

  bool isGovDocBookmarked(String docId) => _bookmarkedGovDocIds.contains(docId);

  List<GovDocCategory> get bookmarkedGovDocs => GovDocCategory.all
      .where((doc) => _bookmarkedGovDocIds.contains(doc.id))
      .toList();

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_bookmarksPrefsKey) ?? const [];
    _bookmarkedGovDocIds
      ..clear()
      ..addAll(saved);
    notifyListeners();
  }

  Future<void> _persistBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksPrefsKey, _bookmarkedGovDocIds.toList());
  }

  void toggleGovDocBookmark(String docId) {
    final matching = GovDocCategory.all.where((d) => d.id == docId);
    final label = matching.isNotEmpty ? matching.first.title : docId;
    if (_bookmarkedGovDocIds.contains(docId)) {
      _bookmarkedGovDocIds.remove(docId);
      _logActivity('Removed bookmark', label);
    } else {
      _bookmarkedGovDocIds.add(docId);
      _logActivity('Bookmarked', label);
    }
    notifyListeners();
    _persistBookmarks();
  }

  List<FileItem> get allFiles => List.unmodifiable(_files);
  List<ActivityEntry> get activity => List.unmodifiable(_activity);
  String get searchQuery => _searchQuery;
  FileCategory? get selectedCategory => _selectedCategory;
  ThemeMode get themeMode => _themeMode;

  List<FileItem> get filteredFiles {
    final query = _searchQuery.trim().toLowerCase();
    return _files.where((file) {
      final matchesCategory = _selectedCategory == null || file.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          file.name.toLowerCase().contains(query) ||
          file.path.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<FileItem> get starredFiles => _files.where((f) => f.isStarred).toList();

  List<FileItem> get recentFiles {
    final sorted = List<FileItem>.from(_files)
      ..sort((a, b) => b.modifiedAt.compareTo(a.modifiedAt));
    return sorted.take(5).toList();
  }

  int get totalStorageBytes => _files.fold<int>(0, (sum, f) => sum + f.sizeBytes);

  int countByCategory(FileCategory category) =>
      _files.where((f) => f.category == category).length;

  int bytesByCategory(FileCategory category) => _files
      .where((f) => f.category == category)
      .fold<int>(0, (sum, f) => sum + f.sizeBytes);

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void selectCategory(FileCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleStar(String fileId) {
    final index = _files.indexWhere((f) => f.id == fileId);
    if (index == -1) return;
    final file = _files[index];
    final updated = file.copyWith(isStarred: !file.isStarred);
    _files[index] = updated;
    _logActivity(updated.isStarred ? 'Starred' : 'Unstarred', updated.name);
    notifyListeners();
  }

  void addFile({
    required String name,
    required FileCategory category,
    required String path,
    int sizeBytes = 1048576,
  }) {
    final newFile = FileItem(
      id: 'f_${DateTime.now().microsecondsSinceEpoch}',
      name: name.trim(),
      category: category,
      sizeBytes: sizeBytes,
      modifiedAt: DateTime.now(),
      path: path.trim().isEmpty ? '/${category.label}' : path.trim(),
    );
    _files.insert(0, newFile);
    _logActivity('Added', newFile.name);
    notifyListeners();
  }

  void deleteFile(String fileId) {
    final index = _files.indexWhere((f) => f.id == fileId);
    if (index == -1) return;
    final removed = _files.removeAt(index);
    _logActivity('Deleted', removed.name);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    final value = mode == ThemeMode.light
        ? 'light'
        : mode == ThemeMode.dark
            ? 'dark'
            : 'system';
    await prefs.setString(_themeModePrefsKey, value);
  }

  void _logActivity(String action, String fileName) {
    _activity.insert(
      0,
      ActivityEntry(
        id: 'a_${DateTime.now().microsecondsSinceEpoch}',
        action: action,
        fileName: fileName,
        timestamp: DateTime.now(),
      ),
    );
  }
}
