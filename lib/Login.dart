import 'package:flutter/material.dart';
import 'api.dart';

class Login extends StatefulWidget {
  final WidgetBuilder destino;

  const Login({
    super.key,
    required this.destino,
  });

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController usuarioController =
      TextEditingController();

  final TextEditingController contrasenaController =
      TextEditingController();

  bool mostrarContrasena = false;
  bool cargando = false;

  // INICIAR SESIÓN
  Future<void> iniciarSesion() async {
    String usuario = usuarioController.text.trim();
    String contrasena = contrasenaController.text;

    if (usuario.isEmpty || contrasena.isEmpty) {
      mostrarMensaje('Completa todos los campos', Colors.orange);
      return;
    }

    setState(() {
      cargando = true;
    });

    try {
      final resultado =
          await ApiService.login(usuario, contrasena);

      if (!mounted) return;

      if (resultado['ok'] == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: widget.destino,
          ),
        );
      } else {
        mostrarMensaje(
          'Usuario o contraseña incorrectos',
          Colors.red,
        );
      }
    } catch (e) {
      if (mounted) {
        mostrarMensaje(
          'Error al conectar con la API',
          Colors.red,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          cargando = false;
        });
      }
    }
  }

  // REGISTRAR USUARIO
  Future<void> registrarUsuario() async {
    final nombre = TextEditingController();
    final usuario = TextEditingController();
    final contrasena = TextEditingController();

    final datos = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('REGISTRAR USUARIO'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nombre,
                  decoration: const InputDecoration(
                    labelText: 'Nombre',
                  ),
                ),
                TextField(
                  controller: usuario,
                  decoration: const InputDecoration(
                    labelText: 'Usuario',
                  ),
                ),
                TextField(
                  controller: contrasena,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Contraseña',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CANCELAR'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  'nombre': nombre.text.trim(),
                  'usuario': usuario.text.trim(),
                  'contrasena': contrasena.text,
                });
              },
              child: const Text('REGISTRAR'),
            ),
          ],
        );
      },
    );

    if (datos == null) return;

    if (datos.values.any((v) => v.trim().isEmpty)) {
      mostrarMensaje('Completa todos los campos', Colors.orange);
      return;
    }

    setState(() {
      cargando = true;
    });

    try {
      final resultado = await ApiService.crearUsuario(
        datos['usuario']!,
        datos['contrasena']!,
        datos['nombre']!,
      );

      if (mounted) {
        mostrarMensaje(
          resultado['mensaje'] ?? 'Usuario registrado',
          Colors.green,
        );
      }
    } catch (e) {
      if (mounted) {
        mostrarMensaje(
          'No se pudo registrar el usuario',
          Colors.red,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          cargando = false;
        });
      }
    }

    nombre.dispose();
    usuario.dispose();
    contrasena.dispose();
  }

  // MOSTRAR MENSAJES
  void mostrarMensaje(String texto, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(texto),
        backgroundColor: color,
      ),
    );
  }

  @override
  void dispose() {
    usuarioController.dispose();
    contrasenaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),

          child: Container(
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.lock,
                  size: 75,
                  color: Colors.deepPurple,
                ),

                const SizedBox(height: 15),

                const Text(
                  'INICIAR SESIÓN',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Ingresa tus datos para continuar',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: usuarioController,
                  decoration: const InputDecoration(
                    labelText: 'Usuario',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: contrasenaController,
                  obscureText: !mostrarContrasena,

                  decoration: InputDecoration(
                    labelText: 'Contraseña',
                    prefixIcon: const Icon(Icons.lock),
                    border: const OutlineInputBorder(),

                    suffixIcon: IconButton(
                      icon: Icon(
                        mostrarContrasena
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),

                      onPressed: () {
                        setState(() {
                          mostrarContrasena =
                              !mostrarContrasena;
                        });
                      },
                    ),
                  ),

                  onSubmitted: (_) => iniciarSesion(),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(
                    onPressed: cargando ? null : iniciarSesion,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),

                    child: cargando
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : const Text(
                            'ENTRAR',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),

                TextButton(
                  onPressed: cargando ? null : registrarUsuario,
                  child: const Text('CREAR CUENTA'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}