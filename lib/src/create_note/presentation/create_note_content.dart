// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart' hide State;

class CreateNoteContent extends StatefulWidget {
  const CreateNoteContent({
    super.key,
    this.id,
    required this.titleController,
    required this.descriptionController,
    required this.bodyController,
  });
  final String? id;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController bodyController;

  @override
  State<CreateNoteContent> createState() => _CreateNoteContentState();
}

class _CreateNoteContentState extends State<CreateNoteContent> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CustomTextField(
          preIcon: Icons.title_rounded,
          controller: widget.titleController,
          label: 'Title',
        ),
        VerticalSpacing(height: .7),
        CustomTextField(
          preIcon: Icons.description,
          controller: widget.descriptionController,
          label: 'Description',
        ),
        VerticalSpacing(height: 1),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.69,
          child: Stack(
            children: [
              CustomTextField(
                controller: widget.bodyController,
                label: 'Body',
                expands: true,
              ),
            ],
          ),
        ),
        VerticalSpacing(height: 1),
      ],
    );
  }
}
