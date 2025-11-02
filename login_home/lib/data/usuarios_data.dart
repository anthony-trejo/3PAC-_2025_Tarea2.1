import 'package:login_home/services/registro_service.dart';

class UserData {
  static final List<RegistroData> _users = [
    RegistroData.validarRegistroWithOutPassword(
      nombre: "Anthony Trejo",
      correo: "anthony.trejo@unah.hn",
      contrasenia: "20222031052",
      telefono: "97829472",
    ),
  ];

  static void addUser(RegistroData user) {
    _users.add(user);
  }

  static void showUsers() {
    _users.forEach((element) {
      print(
        "Nombre:${element.nombre} Correo:${element.correo} Telefono:${element.telefono} Contrasenia:${element.contrasenia} ",
      );
    });
  }

  static bool auth(String correo, String contrasenia) {
    return _users.any(
      (user) => user.correo == correo && user.contrasenia == contrasenia,
    );
  }
}
