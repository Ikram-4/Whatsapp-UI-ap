import 'package:flutter/material.dart';
import 'package:whatsapp_app/info.dart';
import 'package:whatsapp_app/widgets/my_message_card.dart';
import 'package:whatsapp_app/widgets/sender_messagee_card.dart';

class Chatlist extends StatelessWidget {
  const Chatlist({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
    itemCount: messages.length,
    itemBuilder: (context, index) {
      if(messages[index]['isMe']==true){
        //Mymessage -->card
        return MyMessageCard(message: messages[index]['text'].toString(), date: messages[index]['time'].toString());
      }
      //sender message --> card
      return SenderMessageeCard(message: messages[index]['text'].toString(), date: messages[index]['time'].toString());
    },
    );
  }
}
