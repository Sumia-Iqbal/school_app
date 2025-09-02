import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart' hide Uint8List;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../helpers/constants.dart';
import 'package:file_picker/file_picker.dart';

class StudentsController extends GetxController {
  RxList<Map<String, dynamic>> students = RxList([]);
  RxList<Map<String, dynamic>> allStudents = RxList([]); // 🆕 for search
  RxList<Map<String, dynamic>> studentData = RxList([]);
  Rx<Map<String, dynamic>?> selectedStudent = Rx<Map<String, dynamic>?>(null);
  var selectedStudents = <String>[].obs;
  Rx<Map<String, dynamic>?> loggedInStudent = Rx<Map<String, dynamic>?>(null);
  Rx<File?> selectedImage = Rx<File?>(null); // Mobile
  Rx<Uint8List?> selectedImageBytes = Rx<Uint8List?>(null);

  String currentCnic = '';
  String currentPassword = '';

  @override
  void onInit() {
    super.onInit();
    fetchAllStudents();
    supabase.channel('public:students')
        .onPostgresChanges(
      event: PostgresChangeEvent.insert,
      schema: 'public',
      table: 'students',
      callback: (payload) {
        fetchAllStudents(); // add hua to refresh
      },
    )
        .onPostgresChanges(
      event: PostgresChangeEvent.update,
      schema: 'public',
      table: 'students',
      callback: (payload) {
        fetchAllStudents(); // update hua to refresh
      },
    )
        .onPostgresChanges(
      event: PostgresChangeEvent.delete,
      schema: 'public',
      table: 'students',
      callback: (payload) {
        fetchAllStudents(); // delete hua to refresh
      },
    )
        .subscribe();
  }

  // 🖼 Cross-platform image picker
  Future<void> pickImage() async {
    if (kIsWeb) {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
        withData: true,
      );
      if (result != null && result.files.single.bytes != null) {
        selectedImageBytes.value = result.files.single.bytes as Uint8List?;
        log("✅ Web Image selected: ${result.files.single.name}");
      } else {
        log("❌ No image selected on web");
      }
    } else {
      final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        selectedImage.value = File(pickedFile.path);
        log("✅ Mobile Image selected: ${pickedFile.path}");
      } else {
        log("❌ No image selected on mobile");
      }
    }
  }

  Future<String?> uploadImageToSupabase(String studentName) async {
    try {
      final filePath = 'students/${DateTime.now().millisecondsSinceEpoch}_$studentName.jpg';

      if (kIsWeb && selectedImageBytes.value != null) {
        await supabase.storage
            .from('students-pictures')
            .uploadBinary(filePath, selectedImageBytes.value! as Uint8List);
      } else if (!kIsWeb && selectedImage.value != null) {
        final fileBytes = await selectedImage.value!.readAsBytes();
        await supabase.storage
            .from('students-pictures')
            .uploadBinary(filePath, fileBytes);
      } else {
        return null;
      }

      final imageUrl = supabase.storage.from('students-pictures').getPublicUrl(filePath);
      return imageUrl;
    } catch (e) {
      log("❌ uploadImageToSupabase Error: $e");
      return null;
    }
  }

  Future<Map<String, dynamic>?> addStudents(
      String id,
      String name,
      String regNumber,
      String cnicNumber,
      String address,
      String gender,
      String motherName,
      String nationality,
      String status,
      String grade,
      var birthDate,
      String campus,
      String fatherName
      ) async {
    try {
      String? imageUrl = await uploadImageToSupabase(name);

      final response = await supabase.from('students').insert({
        'name': name,
        'cnic_number': cnicNumber,
        'gender': gender,
        'reg_no': regNumber,
        'address': address,
        'mother_name': motherName,
        'father_name': fatherName,
        'nationality': nationality,
        'status': status,
        'class': grade,
        'birth_date': birthDate,
        'campus': campus,
        'picture_url': imageUrl,
      }).select().single();
      await fetchAllStudents();

      return response;
    } catch (e) {
      log("❌ addStudents Error: $e");
      return null;
    }
  }

  Future<void> updateStudent(
      String id,
      String name,
      String regNumber,
      String cnicNumber,
      String address,
      String gender,
      String motherName,
      String nationality,
      String status,
      String grade,
      var birthDate,
      String campus,
      String fatherName,
      ) async {
    try {
      String? imageUrl = await uploadImageToSupabase(name);

      final response = await supabase.from("students").update({
        'name': name,
        'cnic_number': cnicNumber,
        'reg_no': regNumber,
        'address': address,
        'gender': gender,
        'mother_name': motherName,
        'nationality': nationality,
        'status': status,
        'class': grade,
        'birth_date': birthDate,
        'campus': campus,
        'picture_url': imageUrl,
        'father_name': fatherName
      }).eq("id", id).select().maybeSingle();

      if (response != null) {
        log("✅ Student updated successfully");
        Get.snackbar("Success", "Student updated successfully");
        await fetchAllStudents();
      } else {
        log("❌ Failed to update student");
      }
    } catch (e) {
      log("❌ updateStudent Error: $e");
    }
  }

  Future<void> fetchAllStudents() async {
    try {
      final response = await supabase.from("students").select();
      if (response != null) {
        final data = List<Map<String, dynamic>>.from(response);
        students.value = data;
        allStudents.value = data;
      }
    } catch (e) {
      log("❌ error fetching students: $e");
    }
  }

  Future<void> searchStudents(String query) async {
    final results = allStudents
        .where((student) => student['name']
        .toString()
        .toLowerCase()
        .contains(query.toLowerCase()))
        .toList();

    students.value = results;
  }

  Future<void> deleteStudent(String id) async {
    try {
      await supabase.from("students").delete().eq("id", id);
      await fetchAllStudents();
    } catch (e) {
      Get.snackbar("Delete", e.toString());
    }
  }

  Future<String> loginUser(String cnicNumber, String password) async {
    try {
      final response = await supabase
          .from('students')
          .select()
          .eq('cnic_number', cnicNumber)
          .eq('password', password)
          .maybeSingle();

      if (response != null) {
        loggedInStudent.value = response;
        currentCnic = cnicNumber;
        currentPassword = password;
        return "success";
      } else {
        return "Invalid CNIC or password";
      }
    } catch (e) {
      return e.toString();
    }
  }

  Future<Map<String, dynamic>?> fetchStudentData(String cnic, String password) async {
    try {
      final response = await supabase
          .from('students')
          .select()
          .eq('cnic_number', cnic)
          .eq('password', password)
          .maybeSingle();

      if (response != null) {
        studentData.value = [response];
        return response;
      } else {
        return null;
      }
    } catch (e) {
      log("❌ fetchStudentData Error: $e");
      return null;
    }
  }

  void toggleSelection(String id) {
    if (selectedStudents.contains(id)) {
      selectedStudents.remove(id);
    } else {
      selectedStudents.add(id);
    }
  }

  bool isSelected(String id) {
    return selectedStudents.contains(id);
  }

  bool get isSelectionMode => selectedStudents.isNotEmpty;

  void clearSelection() {
    selectedStudents.clear();
  }

  // 🛡 Safe cell value helper
  String safeCellValue(Data? cell) {
    try {
      if (cell == null || cell.value == null) return "";

      final val = cell.value;
      if (val.toString().contains("_Namespace")) return "";

      return val.toString().trim();
    } catch (e) {
      return "";
    }
  }

  Future<void> importStudentsFromExcel(String filePath) async {
    try {
      var bytes = File(filePath).readAsBytesSync();
      var excel = Excel.decodeBytes(bytes);

      for (var table in excel.tables.keys) {
        List<String> headers = [];

        for (var rowIndex = 0; rowIndex < excel.tables[table]!.rows.length; rowIndex++) {
          var row = excel.tables[table]!.rows[rowIndex];

          if (rowIndex == 0) {
            headers = row.map((cell) {
              return safeCellValue(cell).toLowerCase().replaceAll(" ", "_");
            }).toList();
          } else {
            // ❌ Skip fully empty or malformed rows
            if (row.every((cell) => safeCellValue(cell).isEmpty)) continue;

            Map<String, dynamic> student = {};
            for (int i = 0; i < headers.length; i++) {
              student[headers[i]] = i < row.length ? safeCellValue(row[i]) : "";
            }

            log("📌 Student Imported: $student");

            await supabase.from("students").insert(student);
          }
        }
      }

      await fetchAllStudents();
      log("✅ Students imported successfully");
    } catch (e) {
      log("❌ importStudentsFromExcel Error: $e");
    }
  }
}
