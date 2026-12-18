import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/pages/home_page.dart';
import 'package:shared_board/core/style/app_style.dart';

class SharedBoardApp extends StatelessWidget {
  const SharedBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    final body = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: 300,
        maxHeight: 864,
        minWidth: 300,
        maxWidth: 1080,
      ),
      child: HomePage(),
    );

    return MaterialApp(
      home: Scaffold(body: body),
      theme: AppStyle.theme,
    );
  }
}
