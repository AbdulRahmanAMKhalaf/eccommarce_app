import 'package:quickmind_app/core/reusable_widgets/custom_buttons/custom_button.dart';
import 'package:quickmind_app/src/home/home_content.dart';
import 'package:flutter/material.dart';
import 'package:quickmind_app/src/create_note/presentation/create_note_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'QuiekMind',
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 24,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_outlined, size: 30),
          ),
        ],
        actionsPadding: const EdgeInsets.only(right: 10),
        centerTitle: true,
      ),
      floatingActionButton: CustomButton(
        isText: true,
        text: 'Create New Note',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateNoteView()),
          );
        },
      ),
      body: SafeArea(child: HomeContent()),
    );
  }
}
