import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_home/data/usuarios_data.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final correoController = TextEditingController();
  final contraController = TextEditingController();
  bool ocultar = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              Center(
                child: Text(
                  "Bienvenido",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w500),
                ),
              ),
              Center(
                child: Text(
                  "Bienvenido! Listo para administrar tu agenda?",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
                ),
              ),

              SizedBox(height: 50),
              Text("Correo", style: TextStyle(fontSize: 15)),
              SizedBox(height: 10),
              TextField(
                controller: correoController,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  contentPadding: EdgeInsets.all(22),
                  label: Text('Ingrese su correo'),
                  hintText: 'Ingrese su correo',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              SizedBox(height: 20),

              Text("Contraseña", style: TextStyle(fontSize: 15)),
              SizedBox(height: 10),
              TextField(
                controller: contraController,
                // maxLength: 3,
                // maxLines: 4,
                obscureText: ocultar,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  contentPadding: EdgeInsets.all(22),
                  // labelText: 'Holaaa',
                  label: Text('Ingrese su contraseña'),
                  hintText: 'Ingrese su contraseña',
                  prefixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        if (ocultar) {
                          ocultar = false;
                        } else {
                          ocultar = true;
                        }
                      });
                    },
                    icon: Icon(Icons.remove_red_eye_outlined),
                  ),
                ),
              ),
              SizedBox(height: 50),
              //BOTON DE INICIAR SESION
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightGreen.shade300,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(16),
                      ),
                    ),
                    padding: EdgeInsets.all(24),
                  ),
                  onPressed: () {
                    //VALIDACIONES DE DATOS INGRESADOS
                    if (correoController.text.isEmpty ||
                        contraController.text.isEmpty) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            actionsAlignment: MainAxisAlignment.center,
                            content: Text(
                              "Los datos no pueden ir en blanco.",
                              style: TextStyle(fontSize: 20),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  context.pop();
                                },
                                child: Text(
                                  'Entiendo',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                      return;
                    }

                    if (!correoController.text.contains('@unah.hn')) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            actionsAlignment: MainAxisAlignment.center,
                            title: Text(
                              "Advertencia",
                            
                            ),
                            content: Text(
                              "El dominio del correo no es valido.",
                              style: TextStyle(fontSize: 20),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  context.pop();
                                },
                                child: Text(
                                  "Entiendo",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                      return;
                      
                    }

                    if (!(UserData.auth(
                      correoController.text,
                      contraController.text,
                    ))) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            actionsAlignment: MainAxisAlignment.center,
                            title: Text(
                              "Advertencia",
                            
                            ),
                            content: Text(
                              "Correo y contrasenia incorrectos.",
                              style: TextStyle(fontSize: 20),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  context.pop();
                                },
                                child: Text(
                                  "Entiendo",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                      return;
                    }

            
                    context.goNamed('home');
                  },
                  child: Text("Iniciar sesion", style: TextStyle(fontSize: 18)),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: TextButton(
                  onPressed: () {
                    context.goNamed('register');
                  },
                  child: Text("No tienes cuenta? Registrate."),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
