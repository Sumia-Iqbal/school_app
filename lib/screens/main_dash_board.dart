import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:school_app_2/controllers/students_controller.dart';
import 'package:school_app_2/helpers/new_colors.dart';

import '../widgets/students_container.dart';

class MainDashBoard extends StatelessWidget {
  const MainDashBoard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List details = ["Gender",
      "Gender",
      "Date of Birth",
      "Religion",
      "Blood Group",
      "Address",
      "Phone_number",
      "Father",
      "Mother",

    ];
    String image = "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    StudentsController studentsController = Get.put(StudentsController());
    double width = MediaQuery
        .of(context)
        .size
        .width;
    double height = MediaQuery
        .of(context)
        .size
        .height;
    return Column(
        children: [
          Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.07),
                        blurRadius: 10,
                        spreadRadius: 10
                    )
                  ]
              ),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Students",

                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,

                        )),

                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 12,),
                        width: width * 0.5,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.black12)
                        ),
                        child: TextFormField(
                          decoration: InputDecoration(
                              prefixIcon: Icon(
                                  Icons.search, color: Colors.black26),
                              hintText: "Search for students/id/teachers",
                              hintStyle: TextStyle(
                                  color: Colors.black26
                              ),
                              border: InputBorder.none
                          ),
                        )
                    ),

                    Row(children: [
                      IconButton(onPressed: () {},
                        icon: Icon(Icons.notifications_none_outlined),),
                      SizedBox(width: 10),
                      CircleAvatar(radius: 20)
                    ]
                    )
                  ])
          ),
          SizedBox(height: 15),



        ]
    );
  }

  Widget detailItem(String title, String subtitle) {
    return Padding(
      padding: EdgeInsets.only(right: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,

              style: TextStyle(
                  color: secondaryColor
              )),
          Text(subtitle,

              style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold
              ))
        ],
      ),
    );
  }
}
