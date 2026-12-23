import 'package:material_ui/material_ui.dart';

class PantallaResultado extends StatelessWidget {

  final List<List<String>> matriz;
  final String estado;
  final List<int> lineaGanadora;
  final String turno;
  final bool victoriaInmediata;

  const PantallaResultado({
    super.key,
    required this.matriz,
    required this.estado,
    required this.lineaGanadora,
    required this.turno,
    required this.victoriaInmediata,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resultado"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(

          children: [
            const SizedBox(height: 20),
            SizedBox(
              width: 300,
              height: 300,
              child: GridView.builder(

                physics: const NeverScrollableScrollPhysics(),
                itemCount: 9,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                ),

                itemBuilder: (context, index) {
                  int fila = index ~/ 3;
                  int columna = index % 3;

                  return Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: lineaGanadora.contains(index)
                          ? Colors.grey.shade300
                          : Colors.white,
                      border: Border.all(color: Colors.black),
                    ),
                    child: Text(
                      matriz[fila][columna] == "-"
                          ? ""
                          : matriz[fila][columna],
                      style: const TextStyle(fontSize: 32),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),
            Text(
              estado,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            if (estado == "Partida en curso") ...[
              const SizedBox(height: 10),
              Text("Turno del jugador: $turno"),
              const SizedBox(height: 5),
              Text(
                victoriaInmediata
                    ? "$turno tiene una jugada de victoria inmediata."
                    : "$turno no tiene una victoria inmediata.",
              ),
            ],

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Volver"),
            ),
          ],
        ),
      ),
    );
  }
}