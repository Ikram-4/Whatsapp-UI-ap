import 'package:flutter/material.dart';
import 'package:whatsapp_app/colors.dart';

class WebProfileBar extends StatelessWidget {
  const WebProfileBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: MediaQuery.of(context).size.height * 0.07,
   // width: MediaQuery.of(context).size.width * 0.025,
    padding: const EdgeInsets.all(10),
    decoration: const BoxDecoration(
      border: Border(
        right: BorderSide(
          color: dividerColor,
          width: 0.5,
        )
      ),
      color: webAppBarColor,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const CircleAvatar(
          backgroundImage: NetworkImage("https://media.licdn.com/dms/image/D4D03AQHj1fOeXH6m4g/profile-displayphoto-shrink_800_800/0/1677636326461?e=2147483647&v=beta&t=Zk2rYk2b9nE3cX4mFh0nGq8d2r3Q6g8u5rX5l8y5F4"),
          radius: 20,
        ),
      Row(
        children: [
          IconButton(onPressed: (){}, icon: const Icon(Icons.comment,color: Colors.grey,)),
                     IconButton(onPressed: (){}, icon: const Icon(Icons.more_vert,color: Colors.grey,)),

        ],
      ),

      ],
    ),
    );
  }
}
