import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/style/app_style.dart';

enum SlotType { text, image, file, empty }

class Slot extends StatefulWidget {
  const new({
    super.key,
    required this.type,
    this.isMain = false,
    this.isHistory = false,
    this.content,
  });

  final SlotType type;
  final bool isMain;
  final bool isHistory;
  final Object? content;

  static const double _cardSize = 190;

  @override
  State<Slot> createState() => _SlotState();
}

class _SlotState extends State<Slot> {
  SlotType? _type;

  bool get _isEmpty => widget.type == .empty;

  static String _typeToString(SlotType type) => switch (type) {
    .text => 'Text',
    .image => 'image',
    .file => 'file',
    .empty => 'empty',
  };

  @override
  Widget build(BuildContext context) {
    // TODO Error Handling
    if ((widget.type == .text && widget.content is! String) ||
        (widget.type == .image && widget.content is! Image)) {
      print("There's a problem");
      throw (Exception);
    }

    final titleString = _typeToString(widget.type).toUpperCase();

    final borderColor = switch (widget.type) {
      .text => AppColor.accent,
      .image => AppColor.accentPink,
      .file => AppColor.accentPurple,
      .empty => AppColor.textDisabled,
    };

    final number = '1';

    final title = Row(
      mainAxisAlignment: widget.isMain ? .start : .spaceBetween,
      children: [
        Text(
          titleString,
          style: AppTextStyle.bodyBold.apply(color: borderColor),
        ),
        if (!widget.isMain)
          Text(number, style: AppTextStyle.titleBold), //number
      ],
    );

    final content = Center(
      child: Text(
        widget.content as String,
        textAlign: .justify,
        maxLines: 6,
        style: AppTextStyle.bodySmall.apply(overflow: TextOverflow.ellipsis),
      ),
    );

    return Container(
      width: widget.isMain ? 808 : Slot._cardSize,
      height: widget.isMain ? 400 : Slot._cardSize,
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        //color: AppColor.border,
        border: BoxBorder.all(
          color: borderColor,
          width: 1,
          style: BorderStyle.solid,
        ),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Column(
        // card body
        mainAxisAlignment: .start,
        crossAxisAlignment: .center,
        children: [title, content],
      ),
    );
  }

  static const String _loremIpsum =
      'Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. ' +
      'In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. I' +
      'aculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra incep' +
      'tos himenaeos. \n\nLorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium' +
      ' tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada ' +
      'lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.';
}
