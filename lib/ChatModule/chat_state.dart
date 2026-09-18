
import 'package:flutter/cupertino.dart';
import 'package:speech_to_text/speech_to_text.dart';

sealed class ChatState {
    List<ChatMessage> messages = [];
  ScrollController scrollController = ScrollController();
  String speechTxt = '';
  SpeechToText speechToText = SpeechToText();
  bool isSpeechEnable = false;
  bool isSpeechStart = false;

   ChatState({
    required this.messages,
       this.isSpeechStart = false,
       this.isSpeechEnable = false,
       this.speechTxt = '',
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

final class SpeechToTextLoaded extends ChatState {
  SpeechToTextLoaded({
    super.isSpeechStart,
    super.speechTxt,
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