import 'package:get/get.dart';

class MediaController extends GetxController {
  final RxList<MediaItem> mediaItems = <MediaItem>[].obs;
  final RxBool isLoading = false.obs;
  final RxInt selectedTab = 0.obs; // 0 = Photos, 1 = Videos, 2 = Documents

  List<MediaItem> get filteredMedia {
    if (selectedTab.value == 0) {
      return mediaItems.where((item) => item.type == MediaType.photo).toList();
    } else if (selectedTab.value == 1) {
      return mediaItems.where((item) => item.type == MediaType.video).toList();
    } else {
      return mediaItems
          .where((item) => item.type == MediaType.document)
          .toList();
    }
  }

  @override
  void onInit() {
    super.onInit();
    _loadMedia();
  }

  Future<void> _loadMedia() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));

    mediaItems.value = [
      MediaItem(
        id: '1',
        type: MediaType.photo,
        url: 'https://picsum.photos/400/300?random=1',
        thumbnailUrl: 'https://picsum.photos/200/150?random=1',
        name: 'Photo 1',
        size: 2048000,
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
      MediaItem(
        id: '2',
        type: MediaType.photo,
        url: 'https://picsum.photos/400/300?random=2',
        thumbnailUrl: 'https://picsum.photos/200/150?random=2',
        name: 'Photo 2',
        size: 1890000,
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
      MediaItem(
        id: '3',
        type: MediaType.video,
        url: 'https://example.com/video1.mp4',
        thumbnailUrl: 'https://picsum.photos/200/150?random=3',
        name: 'Video 1',
        size: 15000000,
        date: DateTime.now().subtract(const Duration(days: 3)),
      ),
      MediaItem(
        id: '4',
        type: MediaType.document,
        url: 'https://example.com/doc1.pdf',
        thumbnailUrl: 'https://picsum.photos/200/150?random=4',
        name: 'Document.pdf',
        size: 500000,
        date: DateTime.now().subtract(const Duration(days: 4)),
      ),
      MediaItem(
        id: '5',
        type: MediaType.photo,
        url: 'https://picsum.photos/400/300?random=5',
        thumbnailUrl: 'https://picsum.photos/200/150?random=5',
        name: 'Photo 3',
        size: 3200000,
        date: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];
    isLoading.value = false;
  }

  void onTabChanged(int index) {
    selectedTab.value = index;
  }

  void onMediaTap(MediaItem item) {
    // TODO: Open media viewer
  }

  void onSelectMedia(MediaItem item) {
    final index = mediaItems.indexWhere((m) => m.id == item.id);
    if (index != -1) {
      mediaItems[index] = mediaItems[index].copyWith(isSelected: !item.isSelected);
    }
  }
}

enum MediaType { photo, video, document }

class MediaItem {
  final String id;
  final MediaType type;
  final String url;
  final String thumbnailUrl;
  final String name;
  final int size;
  final DateTime date;
  final bool isSelected;

  const MediaItem({
    required this.id,
    required this.type,
    required this.url,
    required this.thumbnailUrl,
    required this.name,
    required this.size,
    required this.date,
    this.isSelected = false,
  });

  MediaItem copyWith({
    String? id,
    MediaType? type,
    String? url,
    String? thumbnailUrl,
    String? name,
    int? size,
    DateTime? date,
    bool? isSelected,
  }) {
    return MediaItem(
      id: id ?? this.id,
      type: type ?? this.type,
      url: url ?? this.url,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      name: name ?? this.name,
      size: size ?? this.size,
      date: date ?? this.date,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}