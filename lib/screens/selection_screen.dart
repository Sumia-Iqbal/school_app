import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:school_app_2/controllers/notifications_controller.dart';

import '../controllers/students_controller.dart';
import '../helpers/colors.dart';
import '../json_data/selection_images.dart';
import '../json_data/updates_box.dart';

class SelectionScreen extends StatelessWidget {
  const SelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    NotificationsController notificationsController =  Get.put(NotificationsController());
    StudentsController studentsController =  Get.put(StudentsController());

    final student = studentsController.studentData.isNotEmpty?studentsController.studentData.first:{};
    return Scaffold(
      backgroundColor: Colors.white,
      body:
         Column(

          children: [


            Container(
              child: Stack(
                  clipBehavior: Clip.none,
                  children:[
                Container(
                  padding:EdgeInsets.symmetric(vertical:30,horizontal:12),
                  decoration:BoxDecoration(
                    color:primaryColor,
                    borderRadius: BorderRadius.only(bottomRight:Radius.circular(20),bottomLeft: Radius.circular(20))
                  ),
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      Row(
                        children:[
                          CircleAvatar(
                            radius:30,
                            backgroundImage: NetworkImage('https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D'),
                          ),
                    SizedBox(width:20),
                Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[
                      Text("Sumia Iqbal",
                          style:TextStyle(
                            color:Colors.white,
                            fontSize: 17,
                            fontWeight:FontWeight.w600,
              
              
                          )
                      ),
              
                      Text("7th class ",
                          style:TextStyle(
                            color:Colors.white70,
              
                            fontWeight:FontWeight.w600,
              
              
                          )
                      ),
              
                    ]
                )
                        ]
                      ),
                      Icon(Icons.notifications,
              
                      color:Colors.white,
              
                      )
              
                    ]
                  )
                ),
                Positioned(
                  bottom:-35,
                  right:20,
                  left:20,
                  child: Container(
                    padding:EdgeInsets.symmetric(horizontal:12,vertical:4),
                    decoration:BoxDecoration(
                  color:Colors.white,
                  borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color:Colors.black.withOpacity(0.1),
                          blurRadius:10,
                          spreadRadius: 10
                        )
                      ]
              
              
                  ),
                    child:TextFormField(
                      decoration:InputDecoration(
                        hintText: "Search",
                        border:InputBorder.none,
                        hintStyle: TextStyle(
                          color:Colors.black,
                          fontSize: 17
              
                        ),
                        prefixIcon: Icon(Icons.search,color:Colors.black)
                      )
                    )
              
              
              
                  ),
                )
              
              
              ]),
            ),
            SizedBox(height:50),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:12.0),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:[
                Text("School Updates",
                style:TextStyle(
                  fontWeight:FontWeight.w600,
                  fontSize:17
                )
                ),
                Text("See all"),


              ]),
            ),


            SizedBox(height:10),
            SizedBox(height:150,
            child:ListView.builder(
              itemCount: notificationsController.notifications.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context,index){
              final notification = notificationsController.notifications[index];

              return
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left side: Text
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "School Updates",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Exam Date",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Your exam start\ndate is 10 Aug 2025",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Right side: Image
                      Image.asset(
                        "assets/images/pngwing.com (8).png", // <-- yahan apni image lagani hai
                        height: 80,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                );            })
            ),
            SizedBox(height:20),
            Text("Academics",
              style:TextStyle(
                fontSize:17,
                fontWeight:FontWeight.w600
              )
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: GridView.builder(
                    itemCount: selection.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4), itemBuilder: (context,index){
                   return Column(
                     children: [
                       Container(
                         height:60,
                         width:60,
                         padding:EdgeInsets.all(12),
                         decoration:BoxDecoration(
                           color:Colors.white,
                           borderRadius:BorderRadius.circular(8),
                           border:Border.all(color:Colors.black26)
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
