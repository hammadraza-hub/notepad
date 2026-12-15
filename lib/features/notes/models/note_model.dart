class NoteModel {
  final int? id;
  final String ownerUid;
  final String title;
  final String content;
  final bool isPinned;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NoteModel({
    this.id,
    required this.ownerUid,
    required this.title,
    required this.content,
    this.isPinned = false,
    this.isFavorite = false,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convert NoteModel into SQLite Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ownerUid': ownerUid,
      'title': title,
      'content': content,
      'isPinned': isPinned ? 1 : 0,
      'isFavorite': isFavorite ? 1 : 0,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  // Convert SQLite Map into NoteModel
  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      id: map['id'] as int?,
      ownerUid: map['ownerUid'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      isPinned: (map['isPinned'] as int) == 1,
      isFavorite: (map['isFavorite'] as int) == 1,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  // Create updated copy of note
  NoteModel copyWith({
    int? id,
    String? title,
    String? content,
    bool? isPinned,
    bool? isFavorite,
    DateTime? updatedAt,
  }) {
    return NoteModel(
      id: id ?? this.id,
      ownerUid: ownerUid,
      title: title ?? this.title,
      content: content ?? this.content,
      isPinned: isPinned ?? this.isPinned,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
