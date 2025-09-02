import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:school_app_2/controllers/students_controller.dart';
import 'package:school_app_2/screens/student_fee_screen_2.dart';
import 'package:school_app_2/screens/student_fees_screen.dart';

import '../helpers/new_colors.dart';
import '../helpers/new_colors.dart' hide primaryColor;

class StudentDetailsScreen extends StatelessWidget {
  var student;
   StudentDetailsScreen({required this.student});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    StudentsController studentsController = Get.put(StudentsController());
    return Scaffold(
    body:Row(children:[
      Expanded(
        child: DefaultTabController(
            length: 3,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.07),
                    blurRadius: 10,
                    spreadRadius: 10,
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(20),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(student["picture_url"]),
                        ),
                        SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(student["name"],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                )),
                            Row(
                              children: [
                                Text("Class ${student["class"]}",
                                    style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold)),
                                SizedBox(width: 10),
                                Container(height: 15, width: 2, color: Colors.white),
                                SizedBox(width: 5),
                                Text("Student ID:${student["reg_no"]}",
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 17)),
                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Column(
                      children: [
                        Row(
                            mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
                          Text("Basic details",

                          style:TextStyle(color:primaryColor,
                          fontSize:18,
                            fontWeight: FontWeight.w600
                          )
                          ),
                          IconButton(onPressed: () {  }, icon: Icon(Icons.more_horiz,
                          color:secondaryColor
                          ),

                          )

                        ]),
                        SizedBox(height:10),
                        Row(children:[
                          detailItem("Gender", student["gender"]),
                          detailItem("Birth date", student["birth_date"]),
                          detailItem("Gender", student["gender"]),
                          detailItem("Gender", student["gender"])



                        ]),
                        SizedBox(height:20),
                        // Row(children:[
                        //   detailItem("Address", student["address"]),
                        //   detailItem("Father ", student["father_name"]),
                        //   detailItem("Mother", student["mother_name"]),
                        //   detailItem("Gender", student["gender"])
                        //
                        //
                        //
                        // ])

                      ],
                    ),

                  ),

                  TabBar(
                    labelColor: primaryColor,
                    unselectedLabelColor: secondaryColor,
                    indicatorColor: primaryColor,
                    tabs: [
                      Tab(text: "Basic Details"),
                      Tab(text: "Fee details"),
                      Tab(text: "Attendance"),
                    ],
                  ),

                  Expanded(
                    child: TabBarView(
                      children: [
                        Center(child:(Text("Details of student"))),


                        StudentFeesScreen2(),

                        // ✅ Attendance
                        Center(child: Text("Attendance Data yahan ayegi")),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )

      ),
    ])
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
