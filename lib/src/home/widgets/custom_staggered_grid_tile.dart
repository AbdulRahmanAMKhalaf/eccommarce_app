import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_spacing/vertical_spacing.dart';
import 'package:quickmind_app/src/create_note/domain/entity/note.dart';

class CustomStaggeredGridTile extends StatelessWidget {
  const CustomStaggeredGridTile({
    super.key,
    required this.crossAxisCellCount,
    required this.mainAxisCellCount,
    required this.noteEntity,
  });
  final int crossAxisCellCount;
  final int mainAxisCellCount;
  final NoteEntity noteEntity;
  @override
  Widget build(BuildContext context) {
    return StaggeredGridTile.count(
      crossAxisCellCount: crossAxisCellCount,
      mainAxisCellCount: mainAxisCellCount,
      child: Container(
        height: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          image: mainAxisCellCount == 1
              ? DecorationImage(
                  image: AssetImage('assets/images/note.jpg'),
                  fit: BoxFit.cover,
                  opacity: 0.30,
                  colorFilter: ColorFilter.mode(
                    Colors.grey.shade400,
                    BlendMode.darken,
                  ),
                )
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 5,
          children: [
            mainAxisCellCount == 2
                ? CustomImage(
                    assetPath: 'assets/images/note.jpg',
                    isNetworkImage: false,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    borderRadius: 12,
                  )
                : SizedBox(),
            const VerticalSpacing(height: 0.5),
            Text(
              noteEntity.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const VerticalSpacing(height: 0.3),
            noteEntity.description.isNotEmpty
                ? Text(
                    noteEntity.description,
                    maxLines: mainAxisCellCount == 2 ? 3 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  )
                : const SizedBox(),
            const Spacer(),
            Row(
              children: [
                Text(
                  noteEntity.createdAt ?? 'Not Avaliable',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Spacer(),
                Text(
                  noteEntity.category,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
