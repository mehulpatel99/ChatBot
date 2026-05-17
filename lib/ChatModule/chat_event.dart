
import 'package:flutter/cupertino.dart';

@immutable
sealed class ChatEvent {}

class SendMessageEvent extends ChatEvent {
  final String message;

  SendMessageEvent({required this.message});
}
class LoadChatsEvent extends ChatEvent {}
class ScrollEvent extends ChatEvent {}
