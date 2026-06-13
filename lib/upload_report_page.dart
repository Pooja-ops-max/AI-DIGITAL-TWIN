import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UploadReportPage extends StatefulWidget {
  const UploadReportPage({super.key});

  @override
  State<UploadReportPage> createState() => _UploadReportPageState();
}

class _UploadReportPageState extends State<UploadReportPage> {
  List<File> uploadedFiles = [];
  Future<void> saveReportToFirestore(File file) async {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    String fileName = file.path.split('/').last;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('reports')
        .add({
          'reportName': fileName,
          'reportType': getFileType(file.path),
          'uploadDate': DateTime.now().toString(),
          'uploadedAt': Timestamp.now(),
        });
  }

  Future<void> pickFiles() async {
    print("Opening picker...");

    FilePickerResult? result = await FilePicker.pickFiles(
      allowMultiple: true,
      type: FileType.any,
    );

    print("Result: $result");

    if (result != null) {
      print("Files selected: ${result.files.length}");

      setState(() {
        uploadedFiles = result.paths
            .where((path) => path != null)
            .map((path) => File(path!))
            .toList();
      });

      print("uploadedFiles length: ${uploadedFiles.length}");
    }
  }

  String getFileType(String path) {
    if (path.endsWith(".pdf")) {
      return "PDF Report";
    }

    if (path.endsWith(".jpg") ||
        path.endsWith(".png") ||
        path.endsWith(".jpeg")) {
      return "Medical Image";
    }

    if (path.endsWith(".mp4")) {
      return "Medical Video";
    }

    return "Medical File";
  }

  IconData getFileIcon(String path) {
    if (path.endsWith(".pdf")) {
      return Icons.picture_as_pdf;
    }

    if (path.endsWith(".jpg") ||
        path.endsWith(".png") ||
        path.endsWith(".jpeg")) {
      return Icons.image;
    }

    if (path.endsWith(".mp4")) {
      return Icons.video_file;
    }

    return Icons.insert_drive_file;
  }

  Color getFileColor(String path) {
    if (path.endsWith(".pdf")) {
      return Colors.redAccent;
    }

    if (path.endsWith(".jpg") ||
        path.endsWith(".png") ||
        path.endsWith(".jpeg")) {
      return Colors.cyanAccent;
    }

    if (path.endsWith(".mp4")) {
      return Colors.purpleAccent;
    }

    return Colors.blueGrey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,

        title: const Text(
          "Upload Medical Reports",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyan,

        onPressed: pickFiles,

        child: const Icon(Icons.add, color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// Top Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),

                gradient: const LinearGradient(
                  colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
                ),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "AI Medical Records",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Upload blood tests, MRI scans, X-rays, PDFs and videos for AI-powered analysis.",
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Uploaded Reports",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: uploadedFiles.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: const [
                          Icon(
                            Icons.cloud_upload,
                            size: 80,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 20),

                          Text(
                            "No Reports Uploaded",
                            style: TextStyle(color: Colors.grey, fontSize: 18),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: uploadedFiles.length,

                      itemBuilder: (context, index) {
                        final file = uploadedFiles[index];

                        return Container(
                          margin: const EdgeInsets.only(bottom: 18),

                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: const Color(0xFF121A2F),

                            borderRadius: BorderRadius.circular(22),
                          ),

                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(15),

                                decoration: BoxDecoration(
                                  color: getFileColor(
                                    file.path,
                                  ).withOpacity(0.2),

                                  borderRadius: BorderRadius.circular(18),
                                ),

                                child: Icon(
                                  getFileIcon(file.path),
                                  color: getFileColor(file.path),
                                  size: 35,
                                ),
                              ),

                              const SizedBox(width: 18),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      file.path.split("/").last,

                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      getFileType(file.path),

                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
