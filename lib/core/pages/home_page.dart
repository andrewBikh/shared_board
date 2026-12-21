import 'dart:collection';

import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/style/app_color.dart';
import 'package:shared_board/core/view_model/clip_item.dart';
import 'package:shared_board/core/widgets/section_title.dart';
import 'package:shared_board/core/widgets/shared_board.dart';
import 'package:shared_board/core/widgets/slot.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget section(Widget title, Widget body) {
    return Column(
      mainAxisAlignment: .start,
      mainAxisSize: .min,
      spacing: 5,
      children: [title, body],
    );
  }

  Map<String, List<ClipItem?>> _buildData() {
    return <String, List<ClipItem?>>{
      "board": [TextItem.dummy("id")],
      "memory": List<ClipItem?>.generate(4, (_) => null),
      "history": List<ClipItem?>.generate(
        8,
        (index) => (index < 5) ? TextItem.dummy(index.toString()) : null,
      ),
    };
  }

  Widget _buildMemory(List<ClipItem?> items) {
    return section(
      SectionTitle(title: "Memory"),
      Column(spacing: 16, children: [...items.map((item) => Slot(item: item))]),
    );
  }

  Widget _buildHistory(List<ClipItem?> items) {
    return section(
      SectionTitle(title: 'History'),
      Column(
        spacing: 16,
        mainAxisSize: .min,
        children: [
          Row(
            mainAxisAlignment: .start,
            spacing: 16,
            children: [
              ...items
                  .sublist(0, 4)
                  .map((item) => Slot(isHistory: true, item: item)),
            ],
          ),
          Row(
            mainAxisAlignment: .start,
            spacing: 16,
            children: [
              ...items
                  .sublist(4, 8)
                  .map((item) => Slot(isHistory: true, item: item)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _buildData();
    if (data['history'] == null ||
        data['memory'] == null ||
        data['board'] == null) {
      throw Exception();
    }

    const divider = Expanded(
      child: Divider(
        thickness: 1,
        color: AppColor.border,
        height: double.infinity,
      ),
    );

    ClipItem boardItem = ImageItem(
      id: "id",
      metaData: .dummy(),
      imageName: "imageName",
    );

    final sharedBoard = Expanded(
      child: Column(
        spacing: 5,
        children: [
          SectionTitle(title: 'Shared Board'),
          SharedBoard(item: data['board']!.first),
        ],
      ),
    );

    final history = _buildHistory(data["history"]!);

    final centerColumn = Expanded(
      child: Column(
        //mainAxisSize: .min,
        mainAxisAlignment: .spaceBetween,
        //crossAxisAlignment: .stretch,
        spacing: 8,
        children: [sharedBoard, history],
      ),
    );

    final memory = _buildMemory(data['memory']!);

    return Padding(
      padding: const .all(8.0),
      child: Row(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: 32,
        children: [centerColumn, memory],
      ),
    );
  }

  static Widget get RightBar => Row();

  static String imgUrl =
      "https://s3-alpha.figma.com/hub/file/4093188630/resized/1200x720/561dfe3e-e5f8-415c-9b26-fbdf94897722-cover.png";
}
