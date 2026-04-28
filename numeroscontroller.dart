import '../model/numerosmodel.dart';

class NumerosController {
  final NumerosModel _model = NumerosModel();

  int  get cantidad  => _model.cantidad;
  bool get completo  => _model.completo;

  String? agregarNumero(String input) {
    // campo vacío
    if (input.trim().isEmpty) {
      return 'Por favor ingrese un número';
    }

    // que sea entero
    final int? numero = int.tryParse(input.trim());
    if (numero == null) {
      return 'Ingrese un número entero válido';
    }

    //  número ≥ 0
    if (numero < 0) {
      return 'Ingrese un número natural (≥ 0)';
    }

    // no superar los 100 números
    if (_model.completo) {
      return 'Ya se ingresaron 100 números. Presione Reiniciar.';
    }

    _model.agregarNumero(numero);   
    return null;
  }
  // ────────────────────────────────────────────────────────────────────────

  Map<String, dynamic> obtenerResumen() => _model.obtenerResumen();
  void reiniciar() => _model.reiniciar();
}