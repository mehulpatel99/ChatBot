import 'package:chatbot/services/api_service.dart';
import 'package:chatbot/utils/LogHelper.dart';
import 'package:chatbot/utils/SessionManager.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speech_to_text/speech_recognition_result.dart';

import 'chat_event.dart';
import 'chat_state.dart';
import 'gemini_service.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {

  ChatBloc() : super(ChatInitial()) {

    /// For scroll logic only
    scroll({bool isFirst = false}){
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (state.scrollController.hasClients) {

          if(isFirst){
            state.scrollController.jumpTo(
              state.scrollController.position.maxScrollExtent,
            );
          }else {
            state.scrollController.animateTo(
              state.scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        }
      });
    }

    on<SendMessageEvent>((event, emit) async {
      // User message
      // final userMessage = event.message;

      final currentMessages = state.messages;//List<ChatMessage>.from(state.messages);
      // USER MESSAGE
      currentMessages.add(
        ChatMessage(
          message: event.message,
          isUser: true,
          isTyping: false
        ),
      );
      emit(ChatLoaded(
      messages:currentMessages
      // [ChatMessage(message: userMessage, isUser: true)],
      ));
      scroll();

      // API Call / AI Response
      await Future.delayed(const Duration(milliseconds: 500));
    //
    //   Map<String,dynamic> param = {
    //     "contents": [
    //       {
    //         "parts": [
    //           {"text": userMessage}
    //         ]
    //       }
    //     ]
    //   };
    //
    // try{
    //   var res = await ApiService().post(requestCode: "", params: param);
    //   var resMsg = res['candidates'][0]['content']['parts'][0]['text'];
    //   currentMessages.add(
    //     ChatMessage(
    //       message: resMsg,
    //       isUser: false,
    //     ),
    //   );
    //   emit(ChatLoaded(
    //     messages: currentMessages//[ChatMessage(message: resMsg, isUser: false)],
    //   ));
    // }catch(e){
    //   LogHelper("Error gemini api : $e");
    // }


      /// This is for live streaming ------------------------
      // currentMessages.add(
      //   ChatMessage(
      //     message: event.message,
      //     isUser: true,
      //   ),
      // );

      currentMessages.add(
        ChatMessage(
          message: "",
          isUser: false,
          isTyping: true
        ),
      );

      emit(ChatLoaded(
        messages: List.from(currentMessages),
      ));

      // LogHelper("call block >>>>.");
      // await for (final chunk in GeminiService().streamGenerateContent(event.message)) {
      //   await Future.delayed(const Duration(milliseconds: 500)); // 👈 delay
      //   currentMessages[currentMessages.length - 1] =
      //       ChatMessage(
      //         message: chunk,
      //         isUser: false,
      //         isTyping: true
      //       );
      //
      //   emit(ChatLoaded(
      //     messages: List.from(currentMessages),
      //   ));
      //
      //   scroll();
      // }

      String previousText = "";
      await for (final chunk in GeminiService().streamGenerateContent(event.message)) {
        String newText = chunk.substring(previousText.length);

        for (int i = 0; i < newText.length; i++) {
          await Future.delayed(const Duration(milliseconds: 20));

          previousText += newText[i];
          currentMessages[currentMessages.length - 1] =
              ChatMessage(
                message: previousText,
                isUser: false,
                isTyping: true,
              );

          emit(ChatLoaded(
            messages: List.from(currentMessages),
          ));

          scroll();
        }
      }

      await SessionManager.saveChats(
        SessionManager.CHAT_HISTORY,
        currentMessages,
      );
    });

    on<LoadChatsEvent>((event, emit) async {
      final chats = await SessionManager.getChats(SessionManager.CHAT_HISTORY,);

      LogHelper("chats list >>>> ${chats.length}");
      if (chats.isNotEmpty) {
        chats.last = ChatMessage(
          message: chats.last.message,
          isUser: false,
          isTyping: false,
        );
      }
      emit(ChatLoaded(messages: chats));
      scroll();
    });

    on<ScrollEvent>((event,emit){
      scroll(isFirst: true);
    });

    on<SpeechInitializeEvent>((event,emit) async {
      var enable = await state.speechToText.initialize();
      state.isSpeechEnable = enable;
     });

    void _onSpeechResult(SpeechRecognitionResult result) {
      add(
        SpeechResultEvent(result.recognizedWords),
      );
    }
    on<SpeechStartEvent>((event, emit) async {
      SpeechToTextLoaded(messages: state.messages,isSpeechStart: true);
      await state.speechToText.listen(
        onResult: _onSpeechResult,
      );
    });

    on<SpeechStopEvent>((event, emit) async {
      await state.speechToText.stop();

      emit( SpeechToTextLoaded(messages: state.messages,isSpeechStart: false));
    });

    on<SpeechResultEvent>((event, emit) {
      emit(
        SpeechToTextLoaded(messages: state.messages,isSpeechStart: state.isSpeechStart,speechTxt: event.text),
      );
    });

  }
  
}