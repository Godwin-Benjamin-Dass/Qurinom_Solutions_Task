class ChatMessageModel {
  String? id;
  String? chatId;
  String? senderId;
  String? content;
  String? messageType;
  List<dynamic>? deletedBy;
  String? status;
  dynamic deliveredAt;
  DateTime? seenAt;
  List<String>? seenBy;
  List<dynamic>? reactions;
  DateTime? sentAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  ChatMessageModel({
    this.id,
    this.chatId,
    this.senderId,
    this.content,
    this.messageType,
    this.deletedBy,
    this.status,
    this.deliveredAt,
    this.seenAt,
    this.seenBy,
    this.reactions,
    this.sentAt,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  ChatMessageModel copyWith({
    String? id,
    String? chatId,
    String? senderId,
    String? content,
    String? messageType,
    List<dynamic>? deletedBy,
    String? status,
    dynamic deliveredAt,
    DateTime? seenAt,
    List<String>? seenBy,
    List<dynamic>? reactions,
    DateTime? sentAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      ChatMessageModel(
        id: id ?? this.id,
        chatId: chatId ?? this.chatId,
        senderId: senderId ?? this.senderId,
        content: content ?? this.content,
        messageType: messageType ?? this.messageType,
        deletedBy: deletedBy ?? this.deletedBy,
        status: status ?? this.status,
        deliveredAt: deliveredAt ?? this.deliveredAt,
        seenAt: seenAt ?? this.seenAt,
        seenBy: seenBy ?? this.seenBy,
        reactions: reactions ?? this.reactions,
        sentAt: sentAt ?? this.sentAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        v: v ?? this.v,
      );

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      ChatMessageModel(
        id: json['id'] as String?,
        chatId: json['chatId'] as String?,
        senderId: json['senderId'] as String?,
        content: json['content'] as String?,
        messageType: json['messageType'] as String?,
        deletedBy: json['deletedBy'] as List<dynamic>?,
        status: json['status'] as String?,
        deliveredAt: json['deliveredAt'],
        seenAt: json['seenAt'] != null ? DateTime.parse(json['seenAt']) : null,
        seenBy: (json['seenBy'] as List<dynamic>?)
            ?.map((e) => e as String)
            .toList(),
        reactions: json['reactions'] as List<dynamic>?,
        sentAt: json['sentAt'] != null ? DateTime.parse(json['sentAt']) : null,
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'])
            : null,
        updatedAt: json['updatedAt'] != null
            ? DateTime.parse(json['updatedAt'])
            : null,
        v: json['v'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'chatId': chatId,
        'senderId': senderId,
        'content': content,
        'messageType': messageType,
        'deletedBy': deletedBy,
        'status': status,
        'deliveredAt': deliveredAt,
        'seenAt': seenAt?.toIso8601String(),
        'seenBy': seenBy,
        'reactions': reactions,
        'sentAt': sentAt?.toIso8601String(),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'v': v,
      };
}
