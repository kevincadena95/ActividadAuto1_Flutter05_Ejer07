import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer07/screens/pantallaResultado.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    String texto = "";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Evaluador de tres en raya"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text("Ingrese los 9 caracteres del tablero:"),
            const SizedBox(height: 10),
            const Text("Utilice X, O o - para las casillas vacías."),
            const SizedBox(height: 10),

            Form(
              key: formKey,
              child: TextFormField(

                maxLength: 9,
                keyboardType: TextInputType.text,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(

                  border: OutlineInputBorder(),
                  hintText: "XOX-OX-OX",
                  counterText: "",
                ),
                onSaved: (valor) {
                  texto = valor ?? "";
                },
              ),
            ),

            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                formKey.currentState!.save();
                procesarTablero(texto, context);
              },
              child: const Text("Evaluar tablero"),
            ),
          ],
        ),
      ),
    );
  }

  void procesarTablero(String texto, BuildContext context) {
    texto = texto.trim().toUpperCase();

    if (!RegExp(r'^[XO-]{9}$').hasMatch(texto)) {
      mostrarError(context, "Ingrese exactamente 9 caracteres: X, O o -.");
      return;
    }

    List<List<String>> matriz = convertirMatriz(texto);

    int cantidadX = 0;
    int cantidadO = 0;

    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (matriz[i][j] == "X") cantidadX++;
        if (matriz[i][j] == "O") cantidadO++;
      }
    }

    List<int> lineasX = buscarLineasGanadoras(matriz, "X");
    List<int> lineasO = buscarLineasGanadoras(matriz, "O");

    bool imposible = (cantidadX - cantidadO).abs() > 1 ||
        cantidadO > cantidadX ||
        (lineasX.isNotEmpty && lineasO.isNotEmpty);

    String estado;
    String turno = "";
    bool victoriaInmediata = false;
    List<int> lineaGanadora = [];

    if (imposible) {
      estado = "Tablero imposible";
    } else if (lineasX.isNotEmpty) {
      estado = "Gana X";
      lineaGanadora = lineasX;
    } else if (lineasO.isNotEmpty) {
      estado = "Gana O";
      lineaGanadora = lineasO;
    } else {
      bool espaciosVacios = false;

      for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
          if (matriz[i][j] == "-") {
            espaciosVacios = true;
          }
        }
      }

      if (!espaciosVacios) {
        estado = "Empate";
      } else {
        estado = "Partida en curso";
        turno = cantidadX == cantidadO ? "X" : "O";
        victoriaInmediata = verificarVictoriaInmediata(matriz, turno);
      }
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PantallaResultado(
          matriz: matriz,
          estado: estado,
          lineaGanadora: lineaGanadora,
          turno: turno,
          victoriaInmediata: victoriaInmediata,
        ),
      ),
    );
  }

  List<List<String>> convertirMatriz(String texto) {
    List<List<String>> matriz = [];

    for (int i = 0; i < 3; i++) {
      List<String> fila = [];

      for (int j = 0; j < 3; j++) {
        fila.add(texto[i * 3 + j]);
      }

      matriz.add(fila);
    }

    return matriz;
  }

  List<int> buscarLineasGanadoras(
      List<List<String>> matriz, String jugador) {
    List<int> casillas = [];

    // Revisar filas
    for (int i = 0; i < 3; i++) {
      bool gana = true;

      for (int j = 0; j < 3; j++) {
        if (matriz[i][j] != jugador) gana = false;
      }

      if (gana) {
        casillas.addAll([i * 3, i * 3 + 1, i * 3 + 2]);
      }
    }

    // Revisar columnas
    for (int j = 0; j < 3; j++) {
      bool gana = true;

      for (int i = 0; i < 3; i++) {
        if (matriz[i][j] != jugador) gana = false;
      }

      if (gana) {
        casillas.addAll([j, j + 3, j + 6]);
      }
    }

    // Revisar diagonales
    bool diagonal1 = true;
    bool diagonal2 = true;

    for (int i = 0; i < 3; i++) {
      if (matriz[i][i] != jugador) diagonal1 = false;
      if (matriz[i][2 - i] != jugador) diagonal2 = false;
    }

    if (diagonal1) casillas.addAll([0, 4, 8]);
    if (diagonal2) casillas.addAll([2, 4, 6]);

    return casillas.toSet().toList();
  }

  bool verificarVictoriaInmediata(
      List<List<String>> matriz, String jugador) {
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (matriz[i][j] == "-") {
          matriz[i][j] = jugador;

          bool gana =
              buscarLineasGanadoras(matriz, jugador).isNotEmpty;

          matriz[i][j] = "-";

          if (gana) return true;
        }
      }
    }

    return false;
  }

  void mostrarError(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }
}