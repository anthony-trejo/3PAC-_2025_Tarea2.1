class RegistroData {
  final String nombre;
  final String correo;
  final String contrasenia;
  final String telefono;

  RegistroData._({
    required this.nombre,
    required this.correo,
    required this.contrasenia,
    required this.telefono,
  });

  factory RegistroData.validarRegistro({
    required String nombre,
    required String correo,
    required String contrasenia,
    required String telefono,
  }) {
    _validarNombre(nombre);
    _validarCorreo(correo);
    _validarTelefono(telefono);
    _validarContrasenia(contrasenia);
    return RegistroData._(
      nombre: nombre,
      correo: correo.trim(),
      contrasenia: contrasenia,
      telefono: telefono.trim(),
    );
  }

  factory RegistroData.validarRegistroWithOutPassword({
    required String nombre,
    required String correo,
    required String contrasenia,
    required String telefono,
  }) {
    _validarNombre(nombre);
    _validarCorreo(correo);
    _validarTelefono(telefono);
    return RegistroData._(
      nombre: nombre,
      correo: correo.trim(),
      contrasenia: contrasenia,
      telefono: telefono.trim(),
    );
  }
  static void _validarNombre(String nombre) {
    if (nombre.isEmpty) {
      throw Exception("El nombre no puede estar vacio.");
    }
  }

  static void _validarCorreo(String correo) {
    if (correo.trim().isEmpty) {
      throw Exception("El correo no puede estar vacio.");
    }
    if (!correo.endsWith("@unah.hn")) {
      throw Exception("El dominio del correo no es valido.");
    }
  }

  static void _validarTelefono(String telefono) {
    if (!(telefono.trim().length == 8)) {
      throw Exception("La cantidad de digitos en el numero no es valido");
    }
  }

  static void _validarContrasenia(String contrasenia) {
    if (!(contrasenia.length >= 6)) {
      throw Exception(
        "Los caracteres de la contrasenia deben ser mayor o igual a 6.",
      );
    }
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(contrasenia) != true) {
      throw Exception("La contrasenia debe contener caracteres especiales.");
    }
  }
}
