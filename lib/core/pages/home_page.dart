import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/widgets/section_title.dart';
import 'package:shared_board/core/widgets/slot.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget section(Widget title, Widget body) {
    return Column(
      mainAxisAlignment: .start,
      spacing: 5,
      children: [title, body],
    );
  }

  @override
  Widget build(BuildContext context) {
    final sharedBoard = section(
      SectionTitle(title: 'Shared Board'),
      Container(
        child: const Slot(type: .text, isMain: true, content: _loremIpsum),
      ),
    );

    final history = section(
      SectionTitle(title: 'History'),
      Row(
        mainAxisAlignment: .start,
        spacing: 16,
        children: [
          Slot(type: .text, content: _loremIpsum),
          Slot(type: .text, content: _loremIpsum),
          Slot(type: .text, content: _loremIpsum),
          Slot(type: .text, content: _loremIpsum),
        ],
      ),
    );

    return Center(
      child: Container(
        width: 808,
        child: Column(children: [sharedBoard, history]),
      ),
    );
  }

  static Widget get body {
    return Column();
  }

  static Widget get RightBar => Row();

  static const String _loremIpsum =
      'Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. ' +
      'In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. I' +
      'aculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra incep' +
      'tos himenaeos. \n\nLorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium' +
      ' tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada ' +
      'lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.';
}
