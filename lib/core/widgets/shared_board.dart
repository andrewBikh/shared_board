import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/style/app_style.dart';
import 'package:shared_board/core/view_model/clip_item.dart';
import 'package:shared_board/core/widgets/icon_button.dart';

enum SlotType { text, image, file, empty }

class SharedBoard extends StatefulWidget {
  new({super.key, this.isHistory = false, this.item});

  final bool isHistory;
  final ClipItem? item;

  @override
  State<SharedBoard> createState() => _SharedBoardState();
}

class _SharedBoardState extends State<SharedBoard> {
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

    // the upper row with content type and position number
    final title = Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(titleString, style: AppTextStyle.bodyBold.apply(color: mainColor)),
        //Text(number, style: AppTextStyle.titleBold), //number
      ],
    );

    final buttonList = Column(
      spacing: 8,
      mainAxisAlignment: .start,
      crossAxisAlignment: .start,
      //mainAxisSize: .min,
      children: [
        IconTextButton(
          icon: Icons.paste,
          text: 'Push',
          onPressed: () => print('Push'),
        ),
        IconTextButton(
          icon: Icons.folder_open,
          text: 'Select File...',
          onPressed: () => print('Select File...'),
        ),
        IconTextButton(
          icon: Icons.copy,
          text: 'Pull',
          onPressed: () => print('Pull'),
        ),
        IconTextButton(
          icon: Icons.save_alt,
          text: 'Save as File...',
          onPressed: () => print('Save as File...'),
        ),
        IconTextButton(
          icon: Icons.preview,
          text: 'Preview',
          onPressed: () => print('Preview'),
        ),
      ],
    );

    final emptyCard = Text("Empty");
    // body: text, image, or file extention
    final content = Expanded(
      child: Container(
        padding: const .symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColor.surface,
          borderRadius: const .all(.circular(16)),
        ),
        child: (type == .empty)
            ? emptyCard
            : switch (widget.item!) {
                TextItem() => _buildTextContent(widget.item as TextItem),
                ImageItem() => _buildImageContent(widget.item as ImageItem),
                FileItem() => _buildFileContent(widget.item as FileItem),
              },
      ),
    );

    final body = Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: .center,
          crossAxisAlignment: .stretch,
          children: [content, buttonList],
        ),
      ),
    );

    // card
    return Expanded(
      child: Container(
        alignment: .topLeft,
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColor.backgroundSecondary,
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
          //mainAxisSize: .max,
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [title, body],
        ),
      ),
    );
  }

  Widget _buildTextContent(TextItem item) {
    return Expanded(
      child: SingleChildScrollView(
        child: Text(
          item.text,
          overflow: .ellipsis,
          textAlign: .justify,
          maxLines: 2000,
          style: TextStyle(inherit: false, color: AppColor.textSecondary),
        ),
      ),
    );
  }

  Widget _buildImageContent(ImageItem item) {
    return Container();
  }

  Widget _buildFileContent(FileItem item) {
    return Text(item.extention);
  }
}
