import 'package:material_ui/material_ui.dart';

enum FileCategory {
  documents('Documents', Icons.description_outlined, Color(0xFF2563EB)),
  images('Images', Icons.image_outlined, Color(0xFF059669)),
  videos('Videos', Icons.videocam_outlined, Color(0xFFDC2626)),
  audio('Audio', Icons.audiotrack_outlined, Color(0xFF7C3AED)),
  archives('Archives', Icons.folder_zip_outlined, Color(0xFFD97706)),
  other('Other', Icons.insert_drive_file_outlined, Color(0xFF64748B));

  const FileCategory(this.label, this.icon, this.accentColor);

  final String label;
  final IconData icon;
  final Color accentColor;
}

class FileItem {
  const FileItem({
    required this.id,
    required this.name,
    required this.category,
    required this.sizeBytes,
    required this.modifiedAt,
    required this.path,
    this.isStarred = false,
  });

  final String id;
  final String name;
  final FileCategory category;
  final int sizeBytes;
  final DateTime modifiedAt;
  final String path;
  final bool isStarred;

  FileItem copyWith({
    String? id,
    String? name,
    FileCategory? category,
    int? sizeBytes,
    DateTime? modifiedAt,
    String? path,
    bool? isStarred,
  }) {
    return FileItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      path: path ?? this.path,
      isStarred: isStarred ?? this.isStarred,
    );
  }
}

class ActivityEntry {
  const ActivityEntry({
    required this.id,
    required this.action,
    required this.fileName,
    required this.timestamp,
  });

  final String id;
  final String action;
  final String fileName;
  final DateTime timestamp;
}
