import 'package:flutter/material.dart';
import '../controller/numeroscontroller.dart';

//atomos

class NumberInputField extends StatelessWidget {
  final TextEditingController controller;
  const NumberInputField({super.key, required this.controller});
  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    decoration: const InputDecoration(
      labelText: 'Número natural',
      border: OutlineInputBorder(),
    ),
  );
}

class ResultRow extends StatelessWidget {
  final String label;
  final String valor;
  const ResultRow({super.key, required this.label, required this.valor});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 15)),
        Text(valor,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.bold)),
      ],
    ),
  );
}

// NumerosView


class NumerosView extends StatefulWidget {
  const NumerosView({super.key});
  @override
  State<NumerosView> createState() => _NumerosViewState();
}

class _NumerosViewState extends State<NumerosView> {

  final ctrl       = TextEditingController();
  final controller = NumerosController();

  String               _error            = '';
  bool                 _mostrarResultado = false;
  Map<String, dynamic> _resumen          = {};


  void _agregar() {

    int? numeroInicial = int.tryParse(ctrl.text);

    if (numeroInicial == null) {
      setState(() => _error = 'Ingrese un número válido para comenzar');
      return;
    }
    controller.reiniciar();
    for (int i = 0; i < 100; i++) {
      int numeroActual = numeroInicial + i;
      final error = controller.agregarNumero(numeroActual.toString());
      if (error != null) {
        setState(() => _error = error);
        return;
      }
    }
    ctrl.clear();
    setState(() {
      _resumen          = controller.obtenerResumen();
      _mostrarResultado = true;
      _error            = '';
    });
  }


  void _reiniciar() {
    controller.reiniciar();
    ctrl.clear();
    setState(() {
      _mostrarResultado = false;
      _resumen          = {};
      _error            = '';
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Análisis de 100 Números')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          // Dato de entrada
          NumberInputField(controller: ctrl),
          const SizedBox(height: 8),

          // Mensaje de error
          if (_error.isNotEmpty)
            Text(_error,
                style: const TextStyle(color: Colors.red, fontSize: 13)),

          const SizedBox(height: 10),

          // Botones: Agregar y Reiniciar
          Row(children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _agregar,
                child: const Text('Agregar'),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: _reiniciar,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white),
              child: const Text('Reiniciar'),
            ),
          ]),

          const SizedBox(height: 12),

          // Progreso
          LinearProgressIndicator(value: controller.cantidad / 100),
          const SizedBox(height: 4),
          Text('${controller.cantidad} / 100 números ingresados',
              style: const TextStyle(fontSize: 12, color: Colors.grey)),

          const SizedBox(height: 20),

          // Datos de salida: tabla de resultados
          if (_mostrarResultado) ...[
            const Divider(),
            const Text('Resultados',
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ResultRow(
                label: 'Menores que 15',
                valor: '${_resumen['menores15']}'),
            ResultRow(
                label: 'Mayores que 50',
                valor: '${_resumen['mayores50']}'),
            ResultRow(
                label: 'Entre 25 y 45',
                valor: '${_resumen['entre25y45']}'),
            ResultRow(
                label: 'Promedio',
                valor:
                (_resumen['promedio'] as double).toStringAsFixed(2)),
          ],
        ],
      ),
    ),
  );
}
class NumerosPage extends StatelessWidget {
  const NumerosPage({super.key});
  @override
  Widget build(BuildContext context) => const NumerosView();
}