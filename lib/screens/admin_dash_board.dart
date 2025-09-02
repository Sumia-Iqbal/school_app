import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:school_app_2/controllers/students_controller.dart';
import 'package:school_app_2/helpers/extensions.dart';
import 'package:school_app_2/helpers/new_colors.dart';
import 'package:school_app_2/screens/main_dash_board.dart';
import 'package:school_app_2/screens/student_dash_board.dart';
import 'package:school_app_2/screens/teacher_dash_board.dart';

import '../sign_up_screen.dart';

class AdminDashBoard extends StatelessWidget {
  var selectedIndex = 0.obs;
  final pages = [
    TeacherDashBoard(),
    TeacherDashBoard(),
    TeacherDashBoard(),
    TeacherDashBoard()
  ];

  @override
  Widget build(BuildContext context) {
    StudentsController studentsController = Get.put(StudentsController());
    double width = MediaQuery
        .of(context)
        .size
        .width;
    double height = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.openScreen(SignUpScreen());
        },
        child: Icon(Icons.add),
      ),
      backgroundColor: bgColor,
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  width: width / 6,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(16),


                  ),
                  child: ListView(

                      children: [
                        Text("School",
                            style: TextStyle(fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            )),
                        SizedBox(height: 10),
                        Divider(),
                        SizedBox(height: 20),
                        navItem("DashBoard", Icons.space_dashboard_outlined, 0),
                        navItem("Students", Icons.school_outlined, 1),
                        navItem("Teachers", Icons.space_dashboard_outlined, 2),
                        navItem("Attendance", Icons.featured_play_list, 3),
                        navItem("DashBoard", Icons.space_dashboard_outlined, 4),
                        navItem("Events", Icons.event, 5),

                        SizedBox(height: 30),
                        navItem("Settings", Icons.settings, 6),
                        navItem("Log out", Icons.logout_outlined, 7),


                      ]
                  )
              ),
              SizedBox(width: 20),
              Obx(() {
                return Expanded(child: pages[selectedIndex.value]);
              })
            ]
        ),
      ),
      bottomNavigationBar: Obx(() {
        if (studentsController.selectedStudents.isEmpty) {
          return SizedBox.shrink();
        }
        return BottomAppBar(
          color: secondaryColor,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
            Text("${studentsController.selectedStudents.length} selected",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
            GestureDetector(
              onTap: () async {
                for (var studentId in studentsController.selectedStudents) {
                  await studentsController.deleteStudent(studentId);
                }
                studentsController.clearSelection(); // selection khali kar do
              },
              child: Container(
              padding:EdgeInsets.symmetric(horizontal:8,),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Row(
                  children: [
                    Text("Delete record",
                        style: TextStyle(
                            color: secondaryColor,
                            fontWeight: FontWeight.bold
                        )
                    ),
                    Icon(Icons.delete, color: Colors.red),


                  ],
                ),
              ),
                        ),
            ),
          SizedBox(width: 10),


          GestureDetector(
              onTap: () async {
                for (var studentId in studentsController.selectedStudents) {
                  await studentsController.deleteStudent(studentId);
                }
                studentsController.clearSelection(); // selection khali kar do
              },
              child: Container(
              padding:EdgeInsets.symmetric(horizontal:8),
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child:

          Row(
            children: [
              Text("Mark as graduated",
                  style: TextStyle(
                      color: secondaryColor,
                      fontWeight: FontWeight.bold
                  )
              ),
               Icon(Icons.done, color: secondaryColor),


            ],
          ),


        ),
        ),
        IconButton(
        icon: Icon(Icons.close, color: Colors.black),
        onPressed: () {
        studentsController.clearSelection();
        studentsController.fetchAllStudents();
        },
        ),
        ],
        )
        ],
        ),
        )
        ,
        );
      }),
    );
  }

  Widget navItem(String name, var icon, int index) {
    return Obx(() {
      return GestureDetector(
        onTap: () {
          selectedIndex.value = index;
        },
        child:
        Container(
          margin: EdgeInsets.only(top: 10),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selectedIndex.value == index ? Colors.white : primaryColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(children: [

            Icon(icon,
              color: selectedIndex.value == index ? primaryColor : Colors.white,
            ),
            SizedBox(width: 5),

            Text(name, style: TextStyle(
                color: selectedIndex.value == index ? primaryColor : Colors
                    .white,
                fontSize: 18
            )),
          ]),
        ),
      );
    });
  }
}
