class NumerosModel {
  int    _menores15  = 0;
  int    _mayores50  = 0;
  int    _entre25y45 = 0;
  double _suma       = 0;
  int    _cantidad   = 0;

  int  get cantidad  => _cantidad;
  bool get completo  => _cantidad >= 100;
  //  dato de entrada
  void agregarNumero(int numero) {
    _suma += numero;
    _cantidad++;

    if (numero < 15)                       _menores15++;
    if (numero > 50)                       _mayores50++;
    if (numero >= 25 && numero <= 45)      _entre25y45++;
  }
  // datos de salida
  Map<String, dynamic> obtenerResumen() => {
    'menores15':  _menores15,
    'mayores50':  _mayores50,
    'entre25y45': _entre25y45,
    'promedio':   _suma / _cantidad,
  };
  void reiniciar() {
    _menores15 = _mayores50 = _entre25y45 = _cantidad = 0;
    _suma = 0;
  }
}