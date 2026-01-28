import 'package:flutter/material.dart';

class NotesCategories {
  final String title;
  final IconData icon;

  NotesCategories({required this.title, required this.icon});
}

List<NotesCategories> notesCategoriesList = [
  NotesCategories(title: 'Work', icon: Icons.work),
  NotesCategories(title: 'Home', icon: Icons.home),
  NotesCategories(title: 'Personal', icon: Icons.person),
  NotesCategories(title: 'Locaked', icon: Icons.lock),
];

class NotesCategoryWidget extends StatelessWidget {
  const NotesCategoryWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.onPressed,
  });
  final IconData icon;
  final String title;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.primary,
        ),
        child: Row(
          spacing: 10,
          children: [
            Icon(icon, color: Colors.white),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
