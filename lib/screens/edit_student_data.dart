import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:school_app_2/helpers/extensions.dart';
import 'package:school_app_2/screens/teacher_dash_board.dart';

import '../controllers/students_controller.dart';
import '../helpers/colors.dart';

class EditStudentData extends StatelessWidget {
  var data;
   EditStudentData({required this.data}) ;

  @override
  Widget build(BuildContext context) {
    StudentsController studentsController = Get.put(StudentsController());

    final nameController = TextEditingController(text: data['name'] ?? '');
    final genderController = TextEditingController(text: data['gender'] ?? '');
    final regNoController = TextEditingController(text: data['reg_no'].toString());
    final cnicController = TextEditingController(text: data['cnic_number'].toString());
    final addressController = TextEditingController(text: data['address'] ?? '');
    final birthDateController = TextEditingController(text: data['birth_date'] ?? '');
    final gradeController = TextEditingController(text: data['class'] ?? '');
    final campusController = TextEditingController(text: data['campus'] ?? '');
    final statusController = TextEditingController(text: data['status'] ?? '');
    final motherController = TextEditingController(text: data['mother_name'] ?? '');
    final fatherController = TextEditingController(text: data['father_name'].toString());
    final nationalityController = TextEditingController(text: data['nationality'] ?? '');


    return Scaffold(

      body: Stack(
        children: [
          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/WhatsApp Image 2025-06-22 at 11.46.09_529b70e0.jpg'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(color: Colors.black.withOpacity(0.4)), // Dark overlay
          ),

          // Form Content
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                constraints: const BoxConstraints(maxWidth: 570),
                decoration: BoxDecoration(
                  color: blueColor.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Obx(() {
                      final fileImage = studentsController.selectedImage.value;
                      final webImage = studentsController.selectedImageBytes.value;

                      ImageProvider imageProvider;

                      if (fileImage != null) {
                        imageProvider = FileImage(fileImage); // Mobile image
                      } else if (webImage != null) {
                        imageProvider = MemoryImage(webImage); // Web image
                      } else {
                        imageProvider =  NetworkImage(
                          data["picture_url"]??"data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBwgHBgkIBwgKCgkLDRYPDQwMDRsUFRAWIB0iIiAdHx8kKDQsJCYxJx8fLT0tMTU3Ojo6Iys/RD84QzQ5OjcBCgoKDQwNGg8PGjclHyU3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3N//AABEIALcAwgMBIgACEQEDEQH/xAAaAAEAAwEBAQAAAAAAAAAAAAAAAwQFAQIH/8QAMxABAAIAAwQIBgIBBQAAAAAAAAECAwQRElJxkRMhMTNBQlFhFDI0gaGiIrFEBSNicoL/xAAUAQEAAAAAAAAAAAAAAAAAAAAA/8QAFBEBAAAAAAAAAAAAAAAAAAAAAP/aAAwDAQACEQMRAD8A+zgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA5N6V+a1eYOiG2Zw6+fl1vE5ynlrM/gFkUrZ2/lpX7zq7gZi98aIvbWs69UQC4AAAAAAAAAAAAAAaoM5N+jia200lRiLWt/GLWnmDStj4de28aorZzDr4WnhCrGVxreTTj1JK5O/mtFfyD1bOz5aR95R2zOJaO2I4Qnrk6R817T+EkZbBjy68ZBQnEvb5r25lcO1vLaWlFYr8sRD0ChXKYlvCK8Ze4yU+fEj7RK4ArRlKVidJmZVMOdMWvtZqR2szHrpi2j0nUGnrtaT7DlJ2qxPrDoAAAAAAAAAAAAIszG1g29o1/Kpk7bOYj3hftGtZj1hmYX8cWk+kxANRUx8zfCxZita/dbjriJZ2b7+3CAe/jcTdqfG4m7VJh5fCthRa396O9Bl979wRfG4m7U+NxN2qXoMvvfu50GX3v3BH8bibtT43E3apOgy+9+50GX3v3BH8biR4VQYl5xLbVtPst9Bl979zoMvvfuCGmavWuzXZ6vV6+MxN2qXoMvvfujzOBTDwta9vHUEuWx5xbzFtPl8FhRyPe24QvAAAAAAAAAAAMvGjYxbR6Tq1Gfna/70zvAv064rwhQzff24Qt5S21g19upUzff24QCePop4KOkzaIjtXo+ingqYVoriVmeyJiQWK5O011m3XPgr4mHbCtpbqn1alZjZ1r49ajnb1nE2Y7YBWAAFnL5eL9d+z0eMxgThTrHXE+IIV7N/TRxj+lFezf00cY/oEWR723CF5RyPe24QvAAAAAAAAAAAKefjTYt/5XOzrV85XXAj2kHn/T7a0mvpZDm+/twh7yE6Yk19YeM339uEAn/wp4KK9/hTwUQd2rRGkWtEemrmr1TCvfWa11c7J07LR6g4sZXBjFnbt1UjxecvgTjW6vljtloUiK12a+AOxERGleyOxy9YvWdqNXQGZjYXR2ms8Y91rN/TRxj+k2LhVxa6T2oc5/HLxHpMQCLI97bhC8o5HvbcIXgAAAAAAAAAAEePG3gWj0iUhPXGgM7LW0x68dDN9/bhCKJnDvrHbE6vV7Ta+1bxjwBcjWcnpHbojwMrPVbF6v8Aj6rGW7inBIBEREaVjTRHjYFMT5o090gDzSsUrs1jTT8vQAAAK+e7j7wsK+e7j7wCHI97bhC8o5HvbcIXgAAAAAAAAAAAAV/hKWtM2meudVXM1imNNa+DScmlbeUGXGLesfxtaHemxN+ebS2K7teRsV3a8gZvTYm/PM6bE355tLYru15GxXdryBm9Nib88zpsTfnm0tiu7XkbFd2vIGb02JvzzOmxN+ebS2K7teRsV3a8gZvTYnhiTzctiXvGlpmdPdp7Fd2vI2K7teQKeQ7yf+q85Fa7scnQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf//Z",
                        );
                      }

                      return CircleAvatar(
                        radius: 45,
                        backgroundImage: imageProvider,
                      );
                    }),

                    const SizedBox(height: 16),
                    const Text(
                      "Add New Student",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 20),

                    const SizedBox(height: 12),

                    ElevatedButton.icon(
                      onPressed: () async {
                        await studentsController.pickImage();
                      },
                      icon: const Icon(Icons.photo, color: Colors.white),
                      label: const Text("Upload Student Picture", style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),

                    const SizedBox(height: 16),

                    _buildTextField("Name", nameController),
                    _buildTextField("Gender", genderController),
                    _buildTextField("Reg No", regNoController),
                    _buildTextField("CNIC number", cnicController),
                    _buildTextField("Address", addressController),
                    _buildTextField("Birth Date", birthDateController),
                    _buildTextField("Class", gradeController),
                    _buildTextField("Campus", campusController),
                    _buildTextField("Status", statusController),
                    _buildTextField("Mother name", motherController),
                    _buildTextField("Nationality", nationalityController),
                    _buildTextField("Father name", fatherController),


                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColor,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () async
                        {
                          studentsController.updateStudent(
                            data["id"],
                            nameController.text,
                            regNoController.text,
                            cnicController.text,
                            regNoController.text,
                            genderController.text,
                            motherController.text,
                            nationalityController.text,

                            statusController.text,
                            gradeController.text,


                            birthDateController.text,
                            campusController.text,

                              fatherController.text
                          );

                        },
                        child: const Text("Submit", style: TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        cursorColor: Colors.white,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white),
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white70, width: 1.5),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 2.0),
          ),
        ),
      ),
    );
  }
}
