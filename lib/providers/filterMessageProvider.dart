import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_chat_app/model/chatGroup.dart';
import 'package:mini_chat_app/model/message.dart';
import 'package:mini_chat_app/providers/loadMessagesProvider.dart';
import 'package:mini_chat_app/providers/searchProvider.dart';
import 'package:mini_chat_app/providers/sendMessageProvider.dart';

// i did not implemented this feature in the app .

final filteredMessagesProvider =
    Provider.family<List<Message>, Chatgroup>((ref, chatGroup) {

  // Read the search query
  final searchQuery = ref.watch(searchProvider);

  // Read old messages
  final loadedMessages = ref.watch(loadMessagesProvider(chatGroup));

  // Read newly sent messages
  final sentMessages = ref.watch(sendMessageProvider(chatGroup));

  return loadedMessages.when(
    data: (messages) {

      // Combine both lists
      final allMessages = [...messages, ...sentMessages];

      // If nothing is typed, show everything
      if (searchQuery.isEmpty) {
        return allMessages;
      }

      // Otherwise filter
      return allMessages.where((message) {

        return message.text
            .toLowerCase()
            .contains(searchQuery.toLowerCase());

      }).toList();
    },

    loading: () => sentMessages,

    error: (error, stack) => sentMessages,
  );
});