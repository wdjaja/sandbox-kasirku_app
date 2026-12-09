import 'package:kasirku_app/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kasirku_app/pages/login.dart';
import 'package:kasirku_app/themes.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        theme: AppThemes.light(),

        home: LoginPage(),
      ),
    );
  }
}
