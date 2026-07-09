
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_chat_app/model/chatGroup.dart';

import 'package:mini_chat_app/model/message.dart';

final sendMessageProvider = 
StateNotifierProvider.family<SendMessageNotifier,List<Message>,Chatgroup>((ref,chatGroup){
  
  return SendMessageNotifier();
}
);
class SendMessageNotifier extends StateNotifier<List<Message>>{
  SendMessageNotifier(): super([]);
  
  void sendMessage(String message){
if(message.trim().isEmpty){
  return;
}


Message newMessage =  Message(name: "Yusma" ,text: message, time: DateTime.now());

List<Message> newList = [...state,newMessage];
state = newList;

 

    
      }
}