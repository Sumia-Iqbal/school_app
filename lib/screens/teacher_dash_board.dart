import 'dart:developer';

import 'package:school_app_2/controllers/leave_controller.dart';
import 'package:school_app_2/helpers/colors.dart' hide primaryColor;
import 'package:school_app_2/helpers/extensions.dart';
import 'package:school_app_2/screens/add_info_screen.dart';
import 'package:school_app_2/screens/edit_student_data.dart';
import 'package:school_app_2/screens/fee_management_screen.dart';
import 'package:school_app_2/screens/requests.dart';
import 'package:school_app_2/screens/select_class.dart';
import 'package:school_app_2/screens/show_request.dart';
import 'package:school_app_2/screens/student_detail_screen.dart';
import 'package:school_app_2/screens/student_details_screen.dart';
import 'package:school_app_2/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';

import '../controllers/students_controller.dart';
import '../helpers/new_colors.dart';
import 'add_notification_screen.dart';
import 'add_time.dart';

class TeacherDashBoard extends StatelessWidget {
  final StudentsController studentsController = Get.put(StudentsController());
  final TextEditingController searchController = TextEditingController();

  final LeaveController leaveController = Get.put(LeaveController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return
    // Scaffold(
    // appBar: AppBar(),
    // drawer: Drawer(
    //   child: ListView(
    //     children: [
    //       UserAccountsDrawerHeader(
    //         accountName: Text("Doctor's Junior School"),
    //         accountEmail: Text('Rawalpindi Campus', style: TextStyle(fontSize: 14)),
    //         currentAccountPicture: CircleAvatar(
    //           backgroundImage: AssetImage('assets/images/WhatsApp Image 2025-06-22 at 11.46.14_8a6cdfc1.jpg'),
    //         ),
    //         decoration: BoxDecoration(color: drawerContainer),
    //       ),
    //       buildDrawerTile(Icons.dashboard, 'Dashboard',  () {}),
    //       buildDrawerTile(Icons.chat, "Add students' result",  () {
    //         context.openScreen(SelectClass());
    //       }),
    //       buildDrawerTile(Icons.timer_outlined, 'Update College Schedule',  () {
    //         context.openScreen(AddTime());
    //       }),
    //       buildDrawerTile(Icons.notification_add, 'Add Update',() {
    //         context.openScreen(AddNotificationScreen());
    //       }),
    //       buildDrawerTile(Icons.payment, 'Fee Management', () {
    //         context.openScreen(FeeManagementScreen());
    //       }),
    //       buildDrawerTile(Icons.receipt, "Student's requests", ()async {
    //         await leaveController.fetchAllLeaveRequests();  // 👈 fetch data first
    //         context.openScreen(Requests(leaveData: leaveController.leaveRequests.toList()));
    //       }),
    //     ],
    //   ),
    // ),
    // body:
    Container(
      child: RefreshIndicator(
        onRefresh: () => studentsController.fetchAllStudents(),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Students",

                                style: TextStyle(
                                  color: primaryColor,
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                width: width * 0.5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.black12),
                                ),
                                child: TextFormField(
                                  controller: searchController,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    prefixIcon: Icon(Icons.search),
                                    hintText:
                                        "Search for students/teachers/settings...",
                                    hintStyle: TextStyle(color: Colors.black26),
                                    suffixIcon: IconButton(
                                      icon: Icon(Icons.clear),
                                      onPressed: () {
                                        searchController.clear();
                                        studentsController.fetchAllStudents();
                                      },
                                    ),
                                  ),
                                  onChanged: (value) {
                                    if (value.isEmpty) {
                                      studentsController.fetchAllStudents();
                                    } else {
                                      studentsController.searchStudents(value);
                                    }
                                  },
                                ),
                              ),

                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.notifications_none_outlined,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  CircleAvatar(radius: 20),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      GestureDetector(
                        onTap: () async {
                          final result = await FilePicker.platform.pickFiles(
                            type: FileType.custom,
                            allowedExtensions: ['xls', 'xlsx'],
                          );

                          if (result != null &&
                              result.files.single.path != null) {
                            await studentsController.importStudentsFromExcel(
                              result.files.single.path!,
                            );
                          } else {
                            log("❌ No file selected");
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.tune, color: primaryColor),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                ],
              ),
            ),
            Obx(() {
              if (studentsController.students.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Text("No students found."),
                    ),
                  ),
                );
              }

              return SliverToBoxAdapter(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    int crossAxisCount = 3; // Default for mobile/tablet
                    if (constraints.maxWidth > 700) {
                      crossAxisCount = 6; // Web/Desktop
                    }

                    return GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 10),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 20,
                        mainAxisExtent: 300,
                      ),
                      itemCount: studentsController.students.length,
                      itemBuilder: (context, index) {
                        var student = studentsController.students[index];
                        return GestureDetector(
                          onTap: () {
                            if (studentsController.isSelectionMode) {
                              studentsController.toggleSelection(
                                student['id'].toString(),
                              );
                            } else {
                              context.openScreen(
                                StudentDetailsScreen(student: student),
                              );
                            }
                          },
                          onLongPress: () {
                            // long press se selection mode start ho jaye
                            studentsController.toggleSelection(
                              student['id'].toString(),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // 🔹 Image + Checkbox overlay
                                Stack(
                                  children: [
                                    Container(
                                      height: 140,
                                      width: double.infinity,
                                      child: Hero(
                                        tag: student['id'].toString(),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          child: Image.network(
                                            student['picture_url'] ?? '',
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                Icon(Icons.image_not_supported),
                                          ),
                                        ),
                                      ),
                                    ),

                                    // ✅ Checkbox overlay if selection mode active
                                    Obx(() {
                                      if (!studentsController.isSelectionMode) {
                                        return SizedBox.shrink();
                                      }
                                      return Positioned(
                                        top: 8,
                                        right: 8,
                                        child: Checkbox(
                                          value: studentsController.isSelected(
                                            student['id'].toString(),
                                          ),
                                          onChanged: (value) {
                                            studentsController.toggleSelection(
                                              student['id'].toString(),
                                            );
                                          },
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                                SizedBox(height: 10),

                                // 🔹 Student Info
                                Text(
                                  student['name'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  student['father_name'] ?? "",
                                  style: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  student['reg_no'].toString(),
                                  style: TextStyle(fontSize: 19),
                                ),

                                Expanded(
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "2023",
                                          style: TextStyle(
                                            color: secondaryColor,
                                            fontSize: 17,
                                          ),
                                        ),
                                        PopupMenuButton(
                                          color: secondaryColor,
                                          onSelected: (value) {
                                            if (value == 'edit') {
                                              context.openScreen(
                                                EditStudentData(data: student),
                                              );
                                            } else if (value == 'delete') {
                                              studentsController.deleteStudent(
                                                student["id"],
                                              );
                                            } else if (value == 'select') {
                                              studentsController
                                                  .toggleSelection(
                                                    student['id'].toString(),
                                                  );
                                            }
                                          },
                                          icon: Icon(Icons.more_horiz),
                                          itemBuilder: (context) {
                                            return [
                                              PopupMenuItem(
                                                value: "edit",
                                                child: Row(
                                                  children: [
                                                    Text("Edit"),
                                                    Icon(Icons.edit),
                                                  ],
                                                ),
                                              ),
                                              PopupMenuItem(
                                                value: "delete",
                                                child: Row(
                                                  children: [
                                                    Text("Delete"),
                                                    Icon(
                                                      Icons.delete,
                                                      color: Colors.red,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              PopupMenuItem(
                                                value: "select",
                                                child: Row(
                                                  children: [
                                                    Text("Select"),
                                                    Icon(Icons.select_all),
                                                  ],
                                                ),
                                              ),
                                            ];
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget buildDrawerTile(IconData icon, String title, VoidCallback onPress) {
    return ListTile(
      leading: Icon(icon, color: drawerContainer),
      title: Text(
        title,
        style: TextStyle(color: drawerContainer, fontWeight: FontWeight.bold),
      ),
      onTap: onPress,
    );
  }
}
