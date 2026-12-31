import '../models/file_item.dart';

class FileRepository {
  List<FileItem> loadInitialFiles() {
    final now = DateTime.now();
    return [
      FileItem(
        id: 'f1',
        name: 'Project_Proposal_2026.pdf',
        category: FileCategory.documents,
        sizeBytes: 2457600,
        modifiedAt: now.subtract(const Duration(minutes: 25)),
        path: '/Documents/Work',
        isStarred: true,
      ),
      FileItem(
        id: 'f2',
        name: 'UI_Mockup_Home.png',
        category: FileCategory.images,
        sizeBytes: 1843200,
        modifiedAt: now.subtract(const Duration(hours: 2)),
        path: '/Pictures/Design',
        isStarred: true,
      ),
      FileItem(
        id: 'f3',
        name: 'Demo_Walkthrough.mp4',
        category: FileCategory.videos,
        sizeBytes: 48234496,
        modifiedAt: now.subtract(const Duration(hours: 5)),
        path: '/Videos/Demos',
      ),
      FileItem(
        id: 'f4',
        name: 'Release_Notes_v1.0.md',
        category: FileCategory.documents,
        sizeBytes: 18432,
        modifiedAt: now.subtract(const Duration(days: 1)),
        path: '/Documents/Notes',
      ),
      FileItem(
        id: 'f5',
        name: 'Podcast_Intro_Track.mp3',
        category: FileCategory.audio,
        sizeBytes: 5767168,
        modifiedAt: now.subtract(const Duration(days: 2)),
        path: '/Music/Audio',
      ),
      FileItem(
        id: 'f6',
        name: 'Assets_Backup_2026.zip',
        category: FileCategory.archives,
        sizeBytes: 134217728,
        modifiedAt: now.subtract(const Duration(days: 3)),
        path: '/Archives',
      ),
      FileItem(
        id: 'f7',
        name: 'Team_Retreat_Photo.jpg',
        category: FileCategory.images,
        sizeBytes: 3932160,
        modifiedAt: now.subtract(const Duration(days: 4)),
        path: '/Pictures/Events',
      ),
      FileItem(
        id: 'f8',
        name: 'Quarterly_Budget.xlsx',
        category: FileCategory.documents,
        sizeBytes: 614400,
        modifiedAt: now.subtract(const Duration(days: 6)),
        path: '/Documents/Finance',
      ),
    ];
  }

  List<ActivityEntry> loadInitialActivity() {
    final now = DateTime.now();
    return [
      ActivityEntry(
        id: 'a1',
        action: 'Starred',
        fileName: 'Project_Proposal_2026.pdf',
        timestamp: now.subtract(const Duration(minutes: 25)),
      ),
      ActivityEntry(
        id: 'a2',
        action: 'Added',
        fileName: 'UI_Mockup_Home.png',
        timestamp: now.subtract(const Duration(hours: 2)),
      ),
      ActivityEntry(
        id: 'a3',
        action: 'Organized',
        fileName: 'Assets_Backup_2026.zip',
        timestamp: now.subtract(const Duration(days: 3)),
      ),
    ];
  }
}
