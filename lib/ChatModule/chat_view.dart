import 'package:chatbot/ChatModule/chat_bloc.dart';
import 'package:chatbot/ChatModule/chat_state.dart';
import 'package:chatbot/utils/LogHelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'chat_event.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ChatBloc>().add(LoadChatsEvent());
    context.read<ChatBloc>().add(ScrollEvent());
    context.read<ChatBloc>().add(SpeechInitializeEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: appBar(),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatBloc,ChatState>(builder: (context, state) {
              var messages = state.messages;
              WidgetsBinding.instance.addPostFrameCallback((_) {

                if (state.scrollController.hasClients) {

                  state.scrollController.animateTo(
                    state.scrollController.position.maxScrollExtent,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                  );
                }
              });
              return ListView.builder(
                // reverse: true,
                controller: state.scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  return itemUI(message);
                },
              );
            },),
          ),


        ],
      ),
      bottomNavigationBar: bottomTextField(),
    );
  }

  itemUI(ChatMessage message){
    final isUser = message.isUser;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: AnimatedOpacity(
        opacity: 1.0,
        duration: const Duration(milliseconds: 300),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75,
          ),
          decoration: BoxDecoration(
            color: isUser ? Colors.deepPurple : Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(18),
              topRight: const Radius.circular(18),
              bottomLeft: Radius.circular(isUser ? 18 : 0),
              bottomRight: Radius.circular(isUser ? 0 : 18),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            message.message + (isUser && message.isTyping ? "..." : ""),
            style: TextStyle(
              color: isUser ? Colors.white : Colors.black87,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  bottomTextField(){
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Type your message...',
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),

              ),
              onSubmitted: (v){
                sendMsg();
              },
            ),
          ),
          const SizedBox(width: 10),
          BlocBuilder<ChatBloc,ChatState>(builder: (context, state) {
            return GestureDetector(
              onTap: (){
                LogHelper("isSpeechEnable  >>> ${state.isSpeechEnable}");
                LogHelper("isSpeechStart >>> ${state.isSpeechStart}");
                if (!state.isSpeechEnable) return;


                if(state.isSpeechStart){
                  context.read<ChatBloc>().add(
                      SpeechStopEvent()
                  );
                }else {
                  context.read<ChatBloc>().add(
                      SpeechStartEvent()
                  );
                }
              },
              child: Container(
                padding:  EdgeInsets.all(14),
                decoration:  BoxDecoration(
                  color: Colors.deepPurple,
                  shape: BoxShape.circle,
                ),
                child: Icon(state.isSpeechStart ? Icons.settings_voice_outlined : Icons.keyboard_voice, color: Colors.white),
              ),
            );
          },),
          const SizedBox(width: 10),

          GestureDetector(
            onTap: (){
             sendMsg();
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.send, color: Colors.white),
            ),
          ),

        ],
      ),
    );
  }

  sendMsg(){
    if (_controller.text.trim().isEmpty) return;

    context.read<ChatBloc>().add(
      SendMessageEvent(
        message: _controller.text,
      ),
    );

    _controller.clear();
  }

  appBar(){
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.deepPurple,
      title: const Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.smart_toy, color: Colors.deepPurple),
          ),
          SizedBox(width: 12),
          Text('AI Chat Bot', style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
