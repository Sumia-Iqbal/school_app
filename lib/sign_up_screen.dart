import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:school_app_2/helpers/extensions.dart';
import 'package:school_app_2/screens/teacher_dash_board.dart';
import '../helpers/colors.dart';
import 'controllers/students_controller.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    StudentsController studentsController = Get.put(StudentsController());

    final nameController = TextEditingController();
    final regNoController = TextEditingController();
    final addressController = TextEditingController();
    final statusController = TextEditingController();
    final motherController = TextEditingController();
    final fatherController = TextEditingController();
    final nationalityController = TextEditingController();
    final campusController = TextEditingController();
    final gradeController = TextEditingController();
    final cnicController = TextEditingController();

    // Gender and Birthdate special handling
    RxString selectedGender = ''.obs;
    Rx<DateTime?> selectedBirthDate = Rx<DateTime?>(null);

    RxBool isLoading = false.obs;

    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bg.jpg'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(color: Colors.black.withOpacity(0.4)),
          ),

          // Form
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
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Profile Pic
                    Obx(() {
                      final fileImage = studentsController.selectedImage.value;
                      final webImage = studentsController.selectedImageBytes.value;
                      ImageProvider imageProvider;

                      if (fileImage != null) {
                        imageProvider = FileImage(fileImage);
                      } else if (webImage != null) {
                        imageProvider = MemoryImage(webImage);
                      } else {
                        imageProvider = const AssetImage('assets/images/default_user.png');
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

                    ElevatedButton.icon(
                      onPressed: () async {
                        await studentsController.pickImage();
                      },
                      icon: const Icon(Icons.photo, color: Colors.white),
                      label: const Text("Upload Student Picture",
                          style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    _buildTextField("Name", nameController),
                    _buildTextField("Reg No", regNoController),
                    _buildTextField("CNIC number", cnicController),
                    _buildTextField("Address", addressController),

                    // Gender Dropdown
                    Obx(() => DropdownButtonFormField<String>(
                      value: selectedGender.value.isEmpty
                          ? null
                          : selectedGender.value,
                      dropdownColor: blueColor,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: "Gender",
                        labelStyle: TextStyle(color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white70),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      items: ["Male", "Female"]
                          .map((gender) => DropdownMenuItem(
                        value: gender,
                        child: Text(gender,
                            style: const TextStyle(color: Colors.white)),
                      ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) selectedGender.value = value;
                      },
                    )),

                    const SizedBox(height: 12),

                    // Birthdate Picker
                    Obx(() {
                      return TextFormField(
                        readOnly: true,
                        controller: TextEditingController(
                          text: selectedBirthDate.value == null
                              ? ""
                              : "${selectedBirthDate.value!.day}-${selectedBirthDate.value!.month}-${selectedBirthDate.value!.year}",
                        ),
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: "Birth Date",
                          labelStyle: TextStyle(color: Colors.white),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white70),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                        ),
                        onTap: () async {
                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2010),
                            firstDate: DateTime(1990),
                            lastDate: DateTime.now(),
                          );
                          if (pickedDate != null) {
                            selectedBirthDate.value = pickedDate;
                          }
                        },
                      );
                    }),

                    _buildTextField("Class", gradeController),
                    _buildTextField("Campus", campusController),
                    _buildTextField("Status", statusController),
                    _buildTextField("Mother name", motherController),
                    _buildTextField("Nationality", nationalityController),
                    _buildTextField("Father name", fatherController),

                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: Obx(() {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () async {
                            isLoading.value = true;
                            try {
                              var response = await studentsController.addStudents(
                                "", // id placeholder
                                nameController.text,
                                regNoController.text,
                                cnicController.text,
                                addressController.text,
                                selectedGender.value,
                                motherController.text,
                                nationalityController.text,
                                statusController.text,
                                gradeController.text,
                                selectedBirthDate.value?.toIso8601String(),
                                campusController.text,
                                fatherController.text,
                              );
                              isLoading.value = false;

                              if (response != null) {
                                Get.showSnackbar(
                                  const GetSnackBar(
                                    message: 'Student added successfully',
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                context.openScreen(TeacherDashBoard());
                              } else {
                                Get.showSnackbar(
                                  const GetSnackBar(
                                    message: 'Something went wrong',
                                    backgroundColor: Colors.redAccent,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            } catch (e) {
                              log(e.toString());
                              Get.showSnackbar(GetSnackBar(message: e.toString()));
                            }
                          },
                          child: isLoading.value
                              ? CircularProgressIndicator(color: primaryColor)
                              : const Text(
                            "Add Student",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        );
                      }),
                    ),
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
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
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
