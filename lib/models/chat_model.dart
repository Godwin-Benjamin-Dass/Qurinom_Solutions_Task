class ChatModel {
  String? id;
  bool? isGroupChat;
  List<Participant>? participants;
  DateTime? createdAt;
  DateTime? updatedAt;
  LastMessage? lastMessage;

  ChatModel({
    this.id,
    this.isGroupChat,
    this.participants,
    this.createdAt,
    this.updatedAt,
    this.lastMessage,
  });

  ChatModel copyWith({
    String? id,
    bool? isGroupChat,
    List<Participant>? participants,
    DateTime? createdAt,
    DateTime? updatedAt,
    LastMessage? lastMessage,
  }) =>
      ChatModel(
        id: id ?? this.id,
        isGroupChat: isGroupChat ?? this.isGroupChat,
        participants: participants ?? this.participants,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        lastMessage: lastMessage ?? this.lastMessage,
      );

  factory ChatModel.fromJson(Map<String, dynamic> json) => ChatModel(
        id: json['_id'] as String?,
        isGroupChat: json['isGroupChat'] as bool?,
        participants: (json['participants'] as List<dynamic>?)
            ?.map((e) => Participant.fromJson(e as Map<dynamic, dynamic>))
            .toList(),
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'])
            : null,
        updatedAt: json['updatedAt'] != null
            ? DateTime.parse(json['updatedAt'])
            : null,
        lastMessage: json['lastMessage'] != null
            ? LastMessage.fromJson(json['lastMessage'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'isGroupChat': isGroupChat,
        'participants': participants?.map((e) => e.toJson()).toList(),
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'lastMessage': lastMessage?.toJson(),
      };
}

class LastMessage {
  String? id;
  String? senderId;
  String? content;
  String? messageType;
  String? fileUrl;
  DateTime? createdAt;

  LastMessage({
    this.id,
    this.senderId,
    this.content,
    this.messageType,
    this.fileUrl,
    this.createdAt,
  });

  LastMessage copyWith({
    String? id,
    String? senderId,
    String? content,
    String? messageType,
    String? fileUrl,
    DateTime? createdAt,
  }) =>
      LastMessage(
        id: id ?? this.id,
        senderId: senderId ?? this.senderId,
        content: content ?? this.content,
        messageType: messageType ?? this.messageType,
        fileUrl: fileUrl ?? this.fileUrl,
        createdAt: createdAt ?? this.createdAt,
      );

  factory LastMessage.fromJson(Map<dynamic, dynamic> json) => LastMessage(
        id: json['id'] as String?,
        senderId: json['senderId'] as String?,
        content: json['content'] as String?,
        messageType: json['messageType'] as String?,
        fileUrl: json['fileUrl'] as String?,
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'senderId': senderId,
        'content': content,
        'messageType': messageType,
        'fileUrl': fileUrl,
        'createdAt': createdAt?.toIso8601String(),
      };
}

class Participant {
  String? id;
  String? name;

  Participant({
    this.id,
    this.name,
  });

  Participant copyWith({
    String? id,
    String? name,
  }) =>
      Participant(
        id: id ?? this.id,
        name: name ?? this.name,
      );

  factory Participant.fromJson(Map<dynamic, dynamic> json) => Participant(
        id: json['id'] as String?,
        name: json['name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}
