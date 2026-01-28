import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:quickmind_app/core/firebase/firebase_services.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/create_note/data/model/create_note/note_model.dart';
import 'package:quickmind_app/src/home/widgets/custom_staggered_grid_tile.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: locator<FirebaseServices>().getAllNotes(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        }
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CustomTextField(
              preIcon: Icons.search,
              controller: TextEditingController(),
              label: 'Search',
              sufIcon: Icons.filter_list_sharp,
            ),
            VerticalSpacing(height: 2),
            StaggeredGrid.count(
              crossAxisCount: 2,
              axisDirection: AxisDirection.down,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: List.generate(
                snapshot.data!.length,
                (index) => CustomStaggeredGridTile(
                  noteEntity: snapshot.data![index].toEntity(),
                  crossAxisCellCount: 1,
                  mainAxisCellCount: index % 2 == 0 ? 2 : 1,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
