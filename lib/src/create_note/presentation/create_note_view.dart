// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:quickmind_app/core/index.dart' hide State;
import 'package:quickmind_app/src/create_note/domain/entity/note.dart';
import 'package:quickmind_app/src/create_note/presentation/bloc/note_bloc.dart';
import 'package:quickmind_app/src/create_note/presentation/create_note_content.dart';
import 'package:quickmind_app/src/create_note/presentation/widgets/bottom_sheet.dart';
import 'package:quickmind_app/src/create_note/presentation/widgets/category_drop_down.dart';

class CreateNoteView extends StatefulWidget {
  const CreateNoteView({super.key});

  @override
  State<CreateNoteView> createState() => _CreateNoteViewState();
}

class _CreateNoteViewState extends State<CreateNoteView> {
  late final TextEditingController titleController;

  late final TextEditingController descriptionController;

  late final TextEditingController categoryController;

  late final TextEditingController bodyController;
  final formKey = GlobalKey<FormState>();
  String? id;
  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    categoryController = TextEditingController(text: 'Personal');
    bodyController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    titleController.dispose();
    descriptionController.dispose();
    categoryController.dispose();
    bodyController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locator<NoteBloc>(),
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Row(
              spacing: 10,
              children: [
                const Text('Create Note'),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.25,
                  child: CategoryDropDown(
                    categoryController: categoryController,
                  ),
                ),
              ],
            ),
            actionsPadding: const EdgeInsets.only(right: 10),
            actions: [
              BlocBuilder<NoteBloc, NoteState>(
                buildWhen: (previous, current) => current.maybeWhen(
                  orElse: () => false,
                  successCreate: () => true,
                  successUpdate: () => true,
                ),
                builder: (context, state) {
                  return CustomTextButton(
                    text: id == null ? 'Save' : 'Update',
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        id == null
                            ? context.read<NoteBloc>().add(
                                NoteEvent.createNote(
                                  NoteEntity(
                                    title: titleController.text,
                                    description: descriptionController.text,
                                    category: categoryController.text,
                                    body: bodyController.text,
                                    createdAt: DateFormat(
                                      'yyyy-MM-dd',
                                    ).format(DateTime.now()),
                                  ),
                                ),
                              )
                            : context.read<NoteBloc>().add(
                                NoteEvent.updateNote(
                                  NoteEntity(
                                    title: titleController.text,
                                    description: descriptionController.text,
                                    category: categoryController.text,
                                    body: bodyController.text,
                                    updatedAt: DateFormat(
                                      'yyyy-MM-dd HH:mm a',
                                    ).format(DateTime.now()),
                                  ),
                                ),
                              );
                      }
                    },
                  );
                },
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              noteBottomSheet(context);
            },
            child: Icon(Icons.add),
          ),
          body: Form(
            key: formKey,
            child: CreateNoteContent(
              titleController: titleController,
              descriptionController: descriptionController,
              bodyController: bodyController,
            ),
          ),
        ),
      ),
    );
  }
}
