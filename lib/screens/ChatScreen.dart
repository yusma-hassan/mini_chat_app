 import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_chat_app/model/chatGroup.dart';

import 'package:mini_chat_app/providers/loadMessagesProvider.dart';
import 'package:mini_chat_app/providers/searchProvider.dart';
import 'package:mini_chat_app/providers/sendMessageProvider.dart';
import 'package:mini_chat_app/providers/statusProvider.dart';
import 'package:mini_chat_app/providers/themeProvider.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final Chatgroup chatgroup ;
  const ChatScreen({super.key,required this.chatgroup});
  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  @override
   // ignore: override_on_non_overriding_member
   final  TextEditingController messageController = TextEditingController();
     final searchController = TextEditingController();


  Widget build(BuildContext context) {
    final loadMessage = ref.watch(loadMessagesProvider(widget.chatgroup));
    final sendMessage = ref.watch(sendMessageProvider(widget.chatgroup));
    
    final showStatus = ref.watch(statusProvider);
  final isDark = ref.watch(themeProvider);
  // ignore: unused_local_variable
  final search = ref.watch(searchProvider);
   
  
    
    return Scaffold(
            backgroundColor: isDark ? Colors.black :Colors.blueGrey[100],

      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? Colors.black87 : Colors.grey[800],
        iconTheme: const  IconThemeData(
          color: Colors.white,
        ),
        title: Row(
          children: [

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.chatgroup.groupName,style: TextStyle(color: Colors.white),),
                  showStatus.when(
                data: (value){
                  if(value){
                    return Text("Online",style: TextStyle(color: Colors.white),);
                  }
                  return Text("Offline",style: TextStyle(color: Colors.white),);
                } ,
                error: (error,stack)=>Text(error.toString()),
                 loading: ()=>const CircularProgressIndicator()),

                 
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                ref.read(themeProvider.notifier).state = !isDark;
                
              },
               icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode   ,color: Colors.white,)) ,
          ],
        ),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(65), 
        child:                 Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade500,
                        width: 1,
                      
                      ),
                      borderRadius: BorderRadius.circular(28)),
                    
                    child: SearchBar(
                    
                      backgroundColor: WidgetStateProperty.all(Colors.grey[800]),
                      hintText: "Search",
                      hintStyle: WidgetStateProperty.all(TextStyle(color: Colors.white54)),
                      elevation: WidgetStateProperty.all(3),
                      textStyle: WidgetStateProperty.all(TextStyle(color: Colors.white)) ,
                      
                      leading: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Icon(Icons.search,color: Colors.white54,),
                      ),
                    
                     controller: searchController,
                     onChanged: (value) {
                       ref.read(searchProvider.notifier).state = value ;
                     },

                    ),
                  ),
                ),),),
        
      body: Container(
            color: isDark ? Colors.black :Colors.blueGrey[100],
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              
              children: [

              
                Expanded(
                     
                     child:  loadMessage.when(
                      data: (messages){
                        final allMessages = [...messages,...sendMessage];
                        return ListView.builder(

                    
                        itemCount: allMessages.length ,
                        itemBuilder: (context, index) {
                            
                          final message = allMessages[index];
                          
                           return Align(
            alignment:message.name == "Yusma"?Alignment.centerRight:
             Alignment.centerLeft, // later you can switch based on sender
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: message.name == "Yusma"? Colors.blue : Colors.grey[800],
                borderRadius:
                 message.name == "Yusma"? BorderRadius.only(
                  topRight: Radius.circular(16),
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
                 bottomRight: Radius.circular(0))
                :BorderRadius.only(
                  topRight: Radius.circular(16),
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(0),
                 bottomRight: Radius.circular(16)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
          Text(
            message.name,
            style:  TextStyle(
              color: message.name == "Yusma"?Colors.white54:Colors.white54,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 3),
          Text(message.text,style: TextStyle(
            color: message.name == "Yusma"?Colors.white:Colors.white70,
            fontSize: 15),),
          const SizedBox(height: 3),
          Text(
            "${message.time.hour}:${message.time.minute}",
            style: TextStyle(
              color: message.name == "Yusma"?Colors.white54:Colors.white54,
              fontSize: 10,
             
            ),
          ),
                ],
              ),
            ),
          );
                        },);

                      }   ,      
                 error: (error,stack) => (Text(error.toString())), 
                      loading: ()=> Center(child: const  CircularProgressIndicator()))
                    
                  
                ),
             
                    Row(
                      children: [
                        Expanded(
                            child: Container(
                             height: 50,
                            
                              decoration: BoxDecoration( 
                                
                                borderRadius: BorderRadius.circular(28),
                                
                               color: Colors.grey[800],
                              
                              ),
                              child: TextField(
                            
                                style: const TextStyle(
                                  color: Colors.white
                                ),
                                cursorColor: Colors.white,
                                cursorWidth: 1,
                                
                                decoration: InputDecoration(
                            
                                  hintText: "Message",
                                  hintStyle: TextStyle(color: Colors.grey[400],
                                fontWeight: FontWeight.bold ),
                                  border: OutlineInputBorder(
                                    
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                    
                                  
                                  ),
                                  
                                 
                                ),
                             controller:messageController ,
                                
                              ),
                            ),
                      
                        ),
                      
                        IconButton(
                            onPressed: () {
                             if (messageController.text.trim().isNotEmpty){

ref.read(sendMessageProvider(widget.chatgroup).notifier).
                            sendMessage(messageController.text);

                            messageController.clear();
                             }
                            
                          }, icon: CircleAvatar(
                            child: Icon(Icons.send,
                            size: 33,),
                            backgroundColor: Colors.blue,
                            maxRadius: 25,)),
                        
                      ],
                    ),
                   
                 
              ],
            ),
        ),
      ),
      
    );
  }
}

