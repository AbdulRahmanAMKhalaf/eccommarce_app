// ignore_for_file: use_build_context_synchronously

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:pinput/pinput.dart';

Future<dynamic> noteBottomSheet(BuildContext context) {
  return showModalBottomSheet(
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    enableDrag: true,
    constraints: BoxConstraints(
      minHeight: MediaQuery.of(context).size.height * 0.3,
      minWidth: double.infinity,
    ),
    context: context,
    builder: (context) => Wrap(
      alignment: WrapAlignment.start,
      direction: Axis.horizontal,
      spacing: 40,
      runSpacing: 25,
      verticalDirection: VerticalDirection.down,
      runAlignment: WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.start,
      children: [
        Column(
          children: [
            IconButton.filled(
              onPressed: () async {
                await FilePicker.platform.pickFiles(
                  type: FileType.custom,
                  allowMultiple: true,
                  allowedExtensions: [
                    'pdf',
                    'doc',
                    'docx',
                    'ppt',
                    'pptx',
                    'txt',
                  ],
                );
                Navigator.pop(context);
              },
              icon: Icon(Icons.upload),
            ),
            Text('Upload File'),
          ],
        ),
        Column(
          children: [
            IconButton.filled(
              onPressed: () async {
                await ImagePicker().pickImage(source: ImageSource.gallery);
                Navigator.pop(context);
              },
              icon: Icon(Icons.image),
            ),
            Text('Images'),
          ],
        ),
        Column(
          children: [
            IconButton.filled(
              onPressed: () async {
                await ImagePicker().pickImage(source: ImageSource.camera);
                Navigator.pop(context);
              },
              icon: Icon(Icons.camera_alt_outlined),
            ),
            Text('Camera'),
          ],
        ),
        Column(
          children: [
            IconButton.filled(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  showDragHandle: true,
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  enableDrag: true,
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height * 0.2,
                    maxHeight: MediaQuery.of(context).size.height * 0.3,
                    minWidth: double.infinity,
                  ),
                  builder: (context) => Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 20,
                    children: [
                      Text(
                        'Enter Password for secure folder',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      Pinput(
                        controller: TextEditingController(),
                        animationCurve: Curves.easeInOut,
                        animationDuration: const Duration(milliseconds: 300),
                        keyboardType: TextInputType.number,
                        length: 4,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,

                        defaultPinTheme: PinTheme(
                          textStyle: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              width: 2,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              icon: Icon(Icons.lock),
            ),
            Text('Secure Folder'),
          ],
        ),
        Column(
          children: [
            IconButton.filled(
              onPressed: () async {
                await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.utc(DateTime.now().year),
                  lastDate: DateTime(2026, 12, 31).toUtc(),
                ).then((value) {
                  DateFormat('yyyy-MM-dd').format(value!).toString();
                });
                await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                Navigator.pop(context);
              },
              icon: Icon(Icons.notification_add),
            ),

            Text('Add Reminder'),
          ],
        ),
      ],
    ),
  );
}
