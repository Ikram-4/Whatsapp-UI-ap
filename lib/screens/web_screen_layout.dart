import 'package:flutter/material.dart';
import 'package:whatsapp_app/colors.dart';
import 'package:whatsapp_app/widgets/chatlist.dart';
import 'package:whatsapp_app/widgets/contacts_list.dart';
import 'package:whatsapp_app/widgets/web_chat_appbar.dart';
import 'package:whatsapp_app/widgets/web_page_bar.dart';
import 'package:whatsapp_app/widgets/web_search_bar.dart';

class WebScreenLayout extends StatelessWidget {
  const WebScreenLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child:Column(
              children: const[
                //web profile bar
            
          WebProfileBar(),  
                //web search bar
                WebSearchBar(),
                Expanded(child: ContactsList()), 
              ],
            ),
          ),
          //web screen
        
          //write in notes about listtiles and this container inside new things
          Container(
            width: MediaQuery.of(context).size.width*0.75,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("lib/assets/backgroundImage.png"),
                fit: BoxFit.cover,
                ),
            ),
            child:
            Column(
              children: [
                //chat app bar
                WebChatAppbar(),
                //chat list
                Expanded(child: Chatlist()),
                //message input box
                Container(height: MediaQuery.of(context).size.height*0.07,
                padding:const EdgeInsets.all(10) ,
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: dividerColor )),
                  color: chatBarMessage,
                ),
                child: Row(
                  children: [
                    IconButton(onPressed: (){},icon: Icon(Icons.emoji_emotions_outlined,color:Colors.grey ,),),
                     IconButton(onPressed: (){},icon: Icon(Icons.attach_file,color:Colors.grey ,),),
                  
                  Expanded(
                    child: Padding(padding: EdgeInsets.only(left:10,right:15),
                  child: TextField(
                    decoration: InputDecoration(
                      fillColor: searchBarColor,
                      filled: true,
                      hintText: "Type a message",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(width: 0,style: BorderStyle.none)
                      ),
                      contentPadding: EdgeInsets.only(left:20)
                    ),
                  ),
                  ) ,),
                    IconButton(onPressed: (){},icon: Icon(Icons.send,color:Colors.grey ,),),
                    IconButton(onPressed: (){},icon: Icon(Icons.mic,color:Colors.grey ,),),
                  ],
                ),
                
                ) 
              ],
            )
          )
        ],
      ),
    );
  }
}
