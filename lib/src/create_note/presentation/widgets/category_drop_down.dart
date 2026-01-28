import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quickmind_app/src/create_note/presentation/bloc/note_bloc.dart';

class CategoryDropDown extends StatelessWidget {
  const CategoryDropDown({super.key, required this.categoryController});
  final TextEditingController categoryController;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteBloc, NoteState>(
      buildWhen: (previous, current) => current.maybeWhen(
        orElse: () => false,
        successGetCategoryType: (category) => true,
      ),
      builder: (context, state) {
        return DropdownButton(
          isExpanded: true,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).brightness == Brightness.light
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.onPrimary,
          ),
          menuWidth: MediaQuery.of(context).size.width * 0.28,
          items: [
            DropdownMenuItem(value: 'Personal', child: Text('Personal')),
            DropdownMenuItem(value: 'Work', child: Text('Work')),
            DropdownMenuItem(value: 'Study', child: Text('Study')),
            DropdownMenuItem(value: 'Event', child: Text('Event')),
          ],
          value: context.read<NoteBloc>().categoryType,
          onChanged: (value) {
            context.read<NoteBloc>().add(NoteEvent.selectCategoryType(value!));
            categoryController.text = value;
          },
          borderRadius: BorderRadius.circular(25),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          underline: SizedBox(),
          icon: Icon(Icons.arrow_drop_down),
          autofocus: true,
          alignment: Alignment.center,

          dropdownColor: Theme.of(context).brightness == Brightness.light
              ? Theme.of(context).colorScheme.onPrimary
              : Theme.of(context).colorScheme.primary,
        );
      },
    );
  }
}
