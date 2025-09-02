import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controllers/students_controller.dart';
import '../helpers/new_colors.dart';

class StudentsContainer extends StatelessWidget {
  const StudentsContainer({Key? key}) : super(key: key);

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
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [

        Container(
          width: width * 0.3,
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Students",
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  PopupMenuButton(
                      onSelected: (value) {
                        if (value == 'edit') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Edit selected")),
                          );
                        } else if (value == 'delete') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Delete selected")),
                          );
                        } else if (value == 'import') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Share selected")),
                          );
                        }
                      },
                      icon: Icon(Icons.more_horiz, color: secondaryColor),
                      itemBuilder: (context){
                    return [
                      PopupMenuItem(child: Text("Add Students"),value:"add"),
                      PopupMenuItem(child: Text("Import students"),value:"import"),


                    ];
                  }),
                ],
              ),
              SizedBox(height: 8),
              Container(
                width: width * 0.3,
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.black26),
                    hintText: "Search for students",
                    hintStyle: TextStyle(color: Colors.black26),
                    border: InputBorder.none,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              SizedBox(
                  height: 318,
                  child:
                  ListView.builder(
                    itemCount: studentsController.students.length,
                    itemBuilder: (context, index) {
                      var student = studentsController.students[index];

                      return InkWell(
                        onTap: () {
                          studentsController.selectedStudent.value = student; // ✅ set selected
                        },
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 20),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundImage: NetworkImage(student["picture_url"] ?? ""),
                              ),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(student["name"] ?? "",
                                      style: TextStyle(
                                          color: primaryColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold)),
                                  Text(student["class"] ?? "",
                                      style: TextStyle(color: secondaryColor)),
                                ],
                              ),
                              Spacer(),
                              Text(student["reg_no"].toString(),
                                  style: TextStyle(color: secondaryColor, fontSize: 17)),
                            ],
                          ),
                        ),
                      );
                    },
                  )
              ),
              SizedBox(height: 20),

            ],
          ),
        ),

        SizedBox(width: 20),
        Expanded(
          child: Obx(() {
            var student = studentsController.selectedStudent.value;
            if (student == null) {
              student = studentsController.students[0];
            }
            return DefaultTabController(
              length: 3, // 👈 yahan tabs count set karo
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

                    // 🔹 Tabs
                    TabBar(
                      labelColor: primaryColor,
                      unselectedLabelColor: secondaryColor,
                      indicatorColor: primaryColor,
                      tabs: [
                        Tab(text: "Basic Details"),
                        Tab(text: "Academics"),
                        Tab(text: "Attendance"),
                      ],
                    ),

                    // 🔹 Tab Views
                    Expanded(
                      child: TabBarView(
                        children: [
                          Center(child:(Text("Details of student"))),


                          Center(child: Text("Academics Data yahan ayegi")),

                          // ✅ Attendance
                          Center(child: Text("Attendance Data yahan ayegi")),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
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
