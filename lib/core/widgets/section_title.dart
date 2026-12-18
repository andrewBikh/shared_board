import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/style/app_style.dart';
import 'package:shared_board/core/widgets/icon_button.dart';

class SectionTitle extends StatelessWidget {
  const new({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      crossAxisAlignment: .center,
      children: [
        // title
        Text(title, style: AppTextStyle.title),
        //buildTitleButton(),
        // action button
        IconTextButton(
          icon: Icons.delete,
          text: 'Clear',
          hoverColor: AppColor.error,
          onPressed: () => print("Clear $title"),
        ),
      ],
    );
  }

  void _doSmth() {}

  Widget buildTitleButton() {
    return TextButton(
      style: AppStyle.buttonStyle,
      onPressed: _doSmth,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Row(
          mainAxisAlignment: .center,
          spacing: 4,
          children: [Icon(Icons.delete, size: 24), Text('Clear')],
        ),
      ),
    );
  }
}
