import 'package:mini_chat_app/model/message.dart';

class Chatgroup {

 final  String groupName;
 final String groupID;
 final Message lastMessage;
 final DateTime lastMessageTime;

 Chatgroup({required this.groupName,
 required this.groupID,
 required this.lastMessage,
 required this.lastMessageTime});

 Chatgroup copywith({
  String ? groupName ,
    String ? groupID ,
  Message ? lastMessage,
  DateTime ? lastMessageTime

 }){
  return  Chatgroup(
    groupName: groupName ?? this.groupName,
    groupID: groupID ?? this.groupID,
     lastMessage: lastMessage ?? this.lastMessage ,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime);
 }
}