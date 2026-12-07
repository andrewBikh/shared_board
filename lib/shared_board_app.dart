import 'package:material_ui/material_ui.dart';
import 'package:shared_board/core/pages/home_page.dart';
import 'package:shared_board/core/style/app_style.dart';

class SharedBoardApp extends StatelessWidget {
  const SharedBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      home: 
      Scaffold(
        body: HomePage(),
      ),
      theme: AppStyle.theme,
    );
  }
}