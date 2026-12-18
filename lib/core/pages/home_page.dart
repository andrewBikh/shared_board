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

  @override
  Widget build(BuildContext context) {
    const divider = Expanded(
      child: Divider(
        thickness: 1,
        color: AppColor.border,
        height: double.infinity,
      ),
    );
    final List<ClipItem> items = _getHistory(9);

    final sharedBoard = Expanded(
      child: Column(
        spacing: 5,
        children: [
          SectionTitle(title: 'Shared Board'),
          SharedBoard(item: items[0]),
        ],
      ),
    );

    final history = section(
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
                  .sublist(1, 5)
                  .map((item) => Slot(isHistory: true, item: item)),
            ],
          ),
          Row(
            mainAxisAlignment: .start,
            spacing: 16,
            children: [
              ...items
                  .sublist(1, 5)
                  .map((item) => Slot(isHistory: true, item: item)),
            ],
          ),
        ],
      ),
    );

    final centerColumn = Expanded(
      child: Column(
        //mainAxisSize: .min,
        mainAxisAlignment: .spaceBetween,
        //crossAxisAlignment: .stretch,
        spacing: 8,
        children: [sharedBoard, history],
      ),
    );

    final memory = section(
      SectionTitle(title: "Memory"),
      Column(
        spacing: 16,
        children: [...items.sublist(1, 5).map((item) => Slot(item: item))],
      ),
    );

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

  static List<ClipItem> _getHistory(int length) => List<TextItem>.generate(
    length,
    (i) => TextItem(
      id: "id$i",
      metaData: ClipMetaData(
        dateAdded: DateTime.now(),
        byteSize: _loremIpsum.length,
      ),
      text: _loremIpsum,
    ),
  );

  static const String _loremIpsum =
      'Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. ' +
      'In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. I' +
      'aculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra incep' +
      'tos himenaeos. \n\nLorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium' +
      ' tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada ' +
      'lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.' +
      'In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. I' +
      'aculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra incep' +
      'tos himenaeos. \n\nLorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium' +
      ' tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada ' +
      'lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.' +
      'Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. ' +
      'In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. I' +
      'aculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra incep' +
      'tos himenaeos. \n\nLorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium' +
      ' tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada ' +
      'lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.' +
      'In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. I' +
      'aculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra incep' +
      'tos himenaeos. \n\nLorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium' +
      ' tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada ' +
      'lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.';

  static String imgUrl =
      "https://s3-alpha.figma.com/hub/file/4093188630/resized/1200x720/561dfe3e-e5f8-415c-9b26-fbdf94897722-cover.png";
}
