import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer07/screens/pantallaInicio.dart';

void main() {
  runApp(const Ejercicio7());
}

class Ejercicio7 extends StatelessWidget {
  const Ejercicio7({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaInicio(),
      },
    );
  }
}
