
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_chat_app/data/fake_messages.dart';
import 'package:mini_chat_app/model/chatGroup.dart';
import 'package:mini_chat_app/model/message.dart';

final loadMessagesProvider  = 
FutureProvider.family<List<Message>,Chatgroup>((ref,chatGroup)async{
await Future.delayed(const Duration(seconds: 3));
if (chatGroup.groupID == "flutter_team"){
  return flutterTeamMessages;
}
else if (chatGroup.groupID == "uni_friends"){
  return uni_friendsMessages;
}
else if (chatGroup.groupID == "study_group"){
  return study_groupMessages;
}
else if (chatGroup.groupID == "family"){
  return familyMessages;
}
else return fakeMessages;


});