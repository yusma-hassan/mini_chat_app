import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_chat_app/data/fakeChatGroups.dart';
import 'package:mini_chat_app/model/chatGroup.dart';

final loadChatGroupsProvider = FutureProvider<List<Chatgroup>>((ref)async{
await Future.delayed(Duration(seconds: 3));
  return fakeChatGroups;
});