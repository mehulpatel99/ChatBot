
import 'package:flutter/cupertino.dart';

@immutable
sealed class ChatEvent {}

class SendMessageEvent extends ChatEvent {
  final String message;

  SendMessageEvent({required this.message});
}
class LoadChatsEvent extends ChatEvent {}
class ScrollEvent extends ChatEvent {}
class SpeechInitializeEvent extends ChatEvent {}
class SpeechStartEvent extends ChatEvent {}
class SpeechStopEvent extends ChatEvent {}
class SpeechResultEvent extends ChatEvent {
  final String text;

  SpeechResultEvent(this.text);
}