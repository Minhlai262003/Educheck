import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:mime/mime.dart';

class FileSelector extends StatefulWidget {
  final void Function(String name, Uint8List bytes, String mime)? onSelected;

  const FileSelector({super.key, this.onSelected});

  @override
  State<FileSelector> createState() => _FileSelectorState();
}

class _FileSelectorState extends State<FileSelector> {
  String message = 'No file selected';

  void handleFile(String name, String mime, Uint8List bytes) {
    setState(() => message = 'Selected: $name');
    widget.onSelected?.call(name, bytes, mime);
  }

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(withData: true);
    if (result != null && result.files.single.bytes != null) {
      final file = result.files.single;
      final mime = lookupMimeType(file.name) ?? 'application/octet-stream';
      handleFile(file.name, mime, file.bytes!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 150,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(message),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: pickFile,
              icon: const Icon(Icons.upload_file),
              label: const Text("Pick from computer"),
            ),
          ],
        ),
      ),
    );
  }
}
