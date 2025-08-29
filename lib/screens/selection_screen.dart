import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../json_data/selection_images.dart';

class SelectionScreen extends StatelessWidget {
  const SelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body:
         Column(

          children: [
            SizedBox(height:30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17),
              child: Row(children: [
                CircleAvatar(
                  radius:30,
                  backgroundImage: NetworkImage("https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D"),
                ),
               SizedBox(width:20),
               Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                  children:[
                    Text("Sumia Iqbal",
                        style:TextStyle(
                          color:Colors.white,
                          fontSize: 20
                        )
                    ),
                    Text("class 7th",
                        style:TextStyle(
                            color:Colors.white70,
                        )
                    )
                  ]
                )
              ],),
            ),
            SizedBox(height:20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: GridView.builder(
                    itemCount: selection.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3), itemBuilder: (context,index){
                   return Column(
                     children: [
                       Container(
                         height:60,
                         width:60,
                         padding:EdgeInsets.all(12),
                         decoration:BoxDecoration(
                           color:Colors.white,
                           shape: BoxShape.circle
                         ),
                         child:Image.asset(selection[index]["image"],
                         height:20,
                           width:20
                         ),

                       ),
                       SizedBox(height:10),
                       Text(selection[index]["name"],
                       style:TextStyle(
                         color:Colors.white,
                       )
                       )
                     ],
                   );
                }),
              ),
            ),
          ],
        ),

    );
  }
}
