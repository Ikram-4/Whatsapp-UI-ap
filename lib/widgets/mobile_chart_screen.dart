import 'package:flutter/material.dart';
import 'package:whatsapp_app/colors.dart';
import 'package:whatsapp_app/info.dart';
import 'package:whatsapp_app/widgets/chatlist.dart';

class MobileChartScreen extends StatelessWidget {
  const MobileChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
 
           backgroundColor: appBarColor,
           title:Text( info[0]['name'].toString(),),
            centerTitle: false,
            actions: [
              IconButton(onPressed: (){}, icon:const Icon(Icons.video_call,color: Colors.grey,)),
              IconButton(onPressed: (){}, icon:const Icon(Icons.call,color: Colors.grey,)),
              IconButton(onPressed: (){}, icon:const Icon(Icons.more_vert,color: Colors.grey)), 
            ],
           

      ),
      body: Column(
        //chatlist
        children: [
          Expanded(child: Chatlist()),
           TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: searchBarColor,
              prefixIcon: const Padding(
                padding: EdgeInsets.only(left: 20,right: 10),
                child: Icon(Icons.emoji_emotions_outlined,color: Colors.grey,),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.only(left: 20,right: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.attach_file,color: Colors.grey,),
                   // SizedBox(width: 10,),
                    Icon(Icons.camera_alt,color: Colors.grey,),
                   // SizedBox(width: 10,),
                    Icon(Icons.mic,color: Colors.grey,),
                  ],
                ),
              ),
hintText: "type a message",
border: OutlineInputBorder(
  borderRadius: BorderRadius.circular(20),
  borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.only(left: 20),
           ),
           )

        ],
        //text input
      ),
    );
  }
}
