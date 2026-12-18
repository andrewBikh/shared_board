/// All the metadata for clip item
class ClipMetaData {
  new({required this.dateAdded, required this.byteSize});
  new dummy() : dateAdded = DateTime.now(), byteSize = 1;

  final DateTime dateAdded;
  final int byteSize;
}

sealed class ClipItem {
  new({required this.id, required this.metaData});

  final String id;
  final ClipMetaData metaData;
}

class TextItem extends ClipItem {
  final String text;
  new({required super.id, required super.metaData, required this.text});

  int get length => 0;
}

class ImageItem extends ClipItem {
  new({required super.id, required super.metaData, required String imageName});

  int get width => 0;
  int get height => 0;
}

class FileItem extends ClipItem {
  new({required super.id, required super.metaData, required String fileName});

  String get extention => '';
}
