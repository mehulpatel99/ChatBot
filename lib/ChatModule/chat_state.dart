
import 'package:flutter/cupertino.dart';

sealed class ChatState {
    List<ChatMessage> messages = [];
  ScrollController scrollController = ScrollController();

   ChatState({
    required this.messages,
   });
}

final class ChatInitial extends ChatState {

  ChatInitial() : super(messages: []);
}

final class ChatLoaded extends ChatState {

   ChatLoaded({
    required super.messages,
  });
}

class ChatMessage {

  final String message;
  final bool isUser;
   bool isTyping;

  ChatMessage({
    required this.message,
    required this.isUser,
    required this.isTyping,
  });

  // TO JSON
  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'isUser': isUser,
      'isTyping': isTyping,
    };
  }

  // FROM JSON
  factory ChatMessage.fromJson(
      Map<String, dynamic> json,
      ) {
    return ChatMessage(
      message: json['message'],
      isUser: json['isUser'],
      isTyping: json['isTyping'] ?? false,
    );
  }
}