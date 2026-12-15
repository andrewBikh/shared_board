import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/style/app_style.dart';
import 'package:shared_board/core/view_model/clip_item.dart';

enum SlotType { text, image, file, empty }

class Slot extends StatefulWidget {
  const new({super.key, this.isHistory = false, this.item});

  final bool isHistory;
  final ClipItem? item;

  static const double _cardSize = 190;

  @override
  State<Slot> createState() => _SlotState();
}

class _SlotState extends State<Slot> {
  bool _isSyncing = false;

  bool get _isEmpty => widget.item == null;

  SlotType get type => this._isEmpty
      ? .empty
      : switch (widget.item!) {
          TextItem() => .text,
          ImageItem() => .image,
          FileItem() => .file,
        };

  static String _typeToString(SlotType type) => switch (type) {
    .text => 'Text',
    .image => 'image',
    .file => 'file',
    .empty => 'empty',
  }.toUpperCase();

  @override
  Widget build(BuildContext context) {
    final titleString = _typeToString(type);

    final mainColor = switch (type) {
      .text => AppColor.accent,
      .image => AppColor.accentPink,
      .file => AppColor.accentPurple,
      .empty => AppColor.textDisabled,
    };

    final borderColor = _isSyncing ? AppColor.warning : mainColor;

    final number = '1';

    // the upper row with content type and position number
    final title = Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(titleString, style: AppTextStyle.bodyBold.apply(color: mainColor)),
        Text(number, style: AppTextStyle.titleBold), //number
      ],
    );

    // body: text, image, or file extention
    final content = Center(
      child: switch (widget.item!) {
        TextItem() => _buildTextContent(widget.item as TextItem),
        ImageItem() => _buildImageContent(widget.item as ImageItem),
        FileItem() => _buildFileContent(widget.item as FileItem),
      },
    );

    return Container(
      width: Slot._cardSize,
      height: Slot._cardSize,
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        //color: AppColor.border,
        border: BoxBorder.all(
          color: borderColor,
          width: 1,
          style: _isEmpty
              ? .none // TODO: dashed border when empty
              : BorderStyle.solid,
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

  Widget _buildTextContent(TextItem item) {
    return Text(
      item.text,
      textAlign: .justify,
      maxLines: 6,
      style: AppTextStyle.bodySmall.apply(overflow: TextOverflow.ellipsis),
    );
  }

  Widget _buildImageContent(ImageItem item) {
    return Container();
  }

  Widget _buildFileContent(FileItem item) {
    return Text(item.extention);
  }

  static const String _loremIpsum =
      'Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. ' +
      'In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. I' +
      'aculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra incep' +
      'tos himenaeos. \n\nLorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium' +
      ' tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada ' +
      'lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.';
}
