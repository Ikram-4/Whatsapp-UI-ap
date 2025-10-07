import 'package:flutter/material.dart';
import 'package:whatsapp_app/colors.dart';

class WebSearchBar extends StatelessWidget {
  const WebSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:MediaQuery.of(context).size.height*0.06,
     // width: MediaQuery.of(context).size.height*0.025,
      padding: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey,
           
          )
        ),
        
      ),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          fillColor: searchBarColor,
          prefixIcon: const Padding(padding: EdgeInsets.symmetric(horizontal: 20),
          child: Icon(Icons.search,color: Colors.grey,),
        ),
        hintStyle:const TextStyle(fontSize: 15),
        hintText: "Search or start new chat",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            style: BorderStyle.none,
            width: 0,

          ),

        ),
        contentPadding: const EdgeInsets.only(left: 10),
      ),
      ),
    );
  }
}
