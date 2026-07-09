import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_chat_app/providers/loadChatGroupsProvider.dart';
import 'package:mini_chat_app/providers/themeProvider.dart';
import 'package:mini_chat_app/screens/ChatScreen.dart';



class  Chatlistscreen extends ConsumerStatefulWidget{
  @override
  ConsumerState<Chatlistscreen> createState() => _ChatlistscreenState();
}

class _ChatlistscreenState extends ConsumerState<Chatlistscreen> {
  @override
  Widget build(BuildContext context) {
    final chatScreen = ref.watch(loadChatGroupsProvider);
    final isDark = ref.watch(themeProvider);
     return Scaffold(
      backgroundColor: isDark ? Colors.black :Colors.blueGrey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? Colors.black87 : Colors.grey[800],
        title: Row(
          children: [
            Expanded(child: 
            const  Text("Mini Chat App",style: TextStyle(color: Colors.white),)),

            IconButton(
              onPressed: () {
                ref.read(themeProvider.notifier).state = !isDark;
                
              },
               icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode   ,color: Colors.white,)) ,
          ],
        ),
        
        
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(2.0),
          child: Column(
            children: [
              Expanded(
                child: chatScreen.when(
                  data: (data){return 
                    ListView.builder(
                     
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                       final chatGroup = data[index];
                       return Padding(
                         padding: const EdgeInsets.only(bottom: 1.0),
                          child: Material(
                            color: Colors.grey,
                            child: InkWell(
                              onTap: (){
                                Navigator.push(context, 
                                MaterialPageRoute(
           builder: (context)=>ChatScreen(chatgroup: chatGroup)),);
                              },
                              child: Container(
                               
                               padding:const EdgeInsets.all(8),
                                
                                child: Row(
                                
                                                     
                                                       
                                  children: [
                                  const  CircleAvatar(
                                      backgroundColor: Colors.blueGrey,
                                      
                                    child:   Icon(Icons.person,size: 35,
                                   ),
                                    ),
                                   const Padding(padding: EdgeInsets.all(5)),
                                    Expanded(
                                      child: Column(
                                        
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                         Text(chatGroup.groupName,
                                         style: const TextStyle(fontSize: 17,
                                         fontWeight: FontWeight.bold),),
                                         Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                           children: [
                                             Text(chatGroup.lastMessage.name.toString(),
                                             style: const TextStyle(color: Colors.black54),),
                                            const Text(": ", style: TextStyle(color: Colors.black54),),
                                             Text(chatGroup.lastMessage.text.toString(),
                                             style: const TextStyle(color: Colors.black54),),
                                           ],
                                         ),
                                        ],
                                      ),
                                    ),
                                    Text(
                               "${chatGroup.lastMessageTime.hour.toString().padLeft(2,'0')}:${chatGroup.lastMessageTime.minute.toString().padLeft(2,'0')}"
                              ,style: TextStyle(color: Colors.black54), ),
                                  ],
                                ),
                              ),
                            ),
                          )
                      
                       );
                    },);},
          
                   error: (error,stack)=>Text(error.toString()),
                    loading: ()=>const Center(child:  CircularProgressIndicator())),
              )
          
            ],
          ),
        ),
      ),
    );
  }
}
/*chatGroup.groupName == "Flutter Team" ?(context) => (FlutterTeamScreen()): 
           (context) => (HomeScreen()) */