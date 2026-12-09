import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'Login.dart';
import 'api.dart';

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi aplicación',

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF3E0),
      ),

      home: Login(
        destino: (context) => const PantallaPrincipal(),
      ),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() =>
      _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  final TextEditingController nombreController =
      TextEditingController();

  bool notificaciones = true;

  @override
  void dispose() {
    nombreController.dispose();
    super.dispose();
  }

  void saludar() {
    String nombre = nombreController.text.trim();

    if (nombre.isEmpty) {
      nombre = 'Tripulante';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '¡Hola, $nombre!',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.deepPurple,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MI APLICACIÓN',
          style: TextStyle(
            color: Colors.yellow,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const Text(
                '¡BIENVENIDO!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.deepOrange,
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 250,
                width: 210,

                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),

                      child: Image.asset(
                        'assets/imagen.jpg',
                        height: 250,
                        width: 210,
                        fit: BoxFit.cover,

                        errorBuilder: (context, error, stackTrace) {
                          return const SizedBox(
                            height: 100,
                            child: Text(
                              'No se pudo cargar la imagen',
                              style: TextStyle(
                                color: Colors.red,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const TextoGiratorio(),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Escribe tu nombre y comienza la aventura.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.purple,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: nombreController,

                decoration: InputDecoration(
                  labelText: 'Nombre del tripulante',

                  labelStyle: const TextStyle(
                    color: Colors.deepPurple,
                  ),

                  hintText: 'Escribe tu nombre aquí',
                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),

                    borderSide: const BorderSide(
                      color: Colors.deepPurple,
                      width: 2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: saludar,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),

                  child: const Text('SALUDAR'),
                ),
              ),

              const SizedBox(height: 10),

              SwitchListTile(
                title: const Text(
                  'Notificaciones',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                subtitle: Text(
                  notificaciones ? 'Activadas' : 'Desactivadas',
                  style: const TextStyle(
                    color: Colors.blueGrey,
                  ),
                ),

                value: notificaciones,
                activeThumbColor: Colors.green,

                onChanged: (valor) {
                  setState(() {
                    notificaciones = valor;
                  });
                },
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    showCupertinoDialog(
                      context: context,

                      builder: (context) {
                        return CupertinoAlertDialog(
                          title: const Text('¡ATENCIÓN!'),

                          content: const Text(
                            '¡Tu aventura está por comenzar!',
                          ),

                          actions: [
                            CupertinoDialogAction(
                              onPressed: () {
                                Navigator.pop(context);
                              },

                              child: const Text('ACEPTAR'),
                            ),
                          ],
                        );
                      },
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),

                  child: const Text('VER INFORMACIÓN'),
                ),
              ),

              const SizedBox(height: 15),

              // NUEVO BOTÓN CRUD
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const UsuariosPage(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),

                  child: const Text(
                    'ADMINISTRAR USUARIOS (CRUD)',
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            const PaginaSalida(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(18),

                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  child: const Text('SALIR'),
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                '¡Buena suerte en tu misión!',
                style: TextStyle(
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// PANTALLA CRUD DE USUARIOS

class UsuariosPage extends StatefulWidget {
  const UsuariosPage({super.key});

  @override
  State<UsuariosPage> createState() => _UsuariosPageState();
}

class _UsuariosPageState extends State<UsuariosPage> {
  List<dynamic> usuarios = [];
  bool cargando = false;

  @override
  void initState() {
    super.initState();
    cargarUsuarios();
  }

  // READ: CONSULTAR USUARIOS
  Future<void> cargarUsuarios() async {
    setState(() {
      cargando = true;
    });

    try {
      final resultado = await ApiService.obtenerUsuarios();

      if (mounted) {
        setState(() {
          usuarios = resultado;
        });
      }
    } catch (e) {
      if (mounted) {
        mensaje('Error al consultar usuarios', Colors.red);
      }
    } finally {
      if (mounted) {
        setState(() {
          cargando = false;
        });
      }
    }
  }

  void mensaje(String texto, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(texto),
        backgroundColor: color,
      ),
    );
  }

  // CREATE Y UPDATE: FORMULARIO
  Future<void> formulario({
    Map<String, dynamic>? usuario,
  }) async {
    final nombre = TextEditingController(
      text: usuario?['nombre'] ?? '',
    );

    final cuenta = TextEditingController(
      text: usuario?['usuario'] ?? '',
    );

    final clave = TextEditingController();

    final datos = await showDialog<Map<String, String>>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: Text(
            usuario == null
                ? 'REGISTRAR USUARIO'
                : 'EDITAR USUARIO',
          ),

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
                  controller: cuenta,
                  decoration: const InputDecoration(
                    labelText: 'Usuario',
                  ),
                ),

                if (usuario == null)
                  TextField(
                    controller: clave,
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
                  'usuario': cuenta.text.trim(),
                  'contrasena': clave.text,
                });
              },
              child: const Text('GUARDAR'),
            ),
          ],
        );
      },
    );

    nombre.dispose();
    cuenta.dispose();
    clave.dispose();

    if (datos == null) return;

    if (datos['nombre']!.isEmpty ||
        datos['usuario']!.isEmpty ||
        (usuario == null &&
            datos['contrasena']!.isEmpty)) {
      mensaje('Completa los campos obligatorios', Colors.orange);
      return;
    }

    try {
      if (usuario == null) {
        await ApiService.crearUsuario(
          datos['usuario']!,
          datos['contrasena']!,
          datos['nombre']!,
        );

        mensaje('Usuario creado correctamente', Colors.green);
      } else {
        await ApiService.actualizarUsuario(
          int.parse(usuario['id'].toString()),
          datos['usuario']!,
          datos['nombre']!,
        );

        mensaje('Usuario actualizado correctamente', Colors.green);
      }

      await cargarUsuarios();
    } catch (e) {
      mensaje('Error al guardar usuario', Colors.red);
    }
  }

  // DELETE: ELIMINAR USUARIO
  Future<void> eliminarUsuario(
    Map<String, dynamic> usuario,
  ) async {
    final confirmar = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('ELIMINAR USUARIO'),

          content: Text(
            '¿Deseas eliminar a ${usuario['nombre']}?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('CANCELAR'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('ELIMINAR'),
            ),
          ],
        );
      },
    );

    if (confirmar != true) return;

    try {
      await ApiService.eliminarUsuario(
        int.parse(usuario['id'].toString()),
      );

      mensaje('Usuario eliminado', Colors.green);

      await cargarUsuarios();
    } catch (e) {
      mensaje('Error al eliminar usuario', Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CRUD DE USUARIOS'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            onPressed: cargarUsuarios,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => formulario(),
        backgroundColor: Colors.deepPurple,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      body: cargando
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : usuarios.isEmpty
              ? const Center(
                  child: Text('No hay usuarios registrados'),
                )
              : ListView.builder(
                  itemCount: usuarios.length,

                  itemBuilder: (context, index) {
                    final u = Map<String, dynamic>.from(
                      usuarios[index],
                    );

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),

                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.person),
                        ),

                        title: Text(u['nombre'] ?? ''),

                        subtitle: Text(
                          'Usuario: ${u['usuario']}',
                        ),

                        trailing: Wrap(
                          spacing: 4,
                          children: [
                            IconButton(
                              onPressed: () {
                                formulario(usuario: u);
                              },
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.blue,
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                eliminarUsuario(u);
                              },
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

// TEXTO QUE GIRA ENCIMA DE LA FOTO

class TextoGiratorio extends StatefulWidget {
  const TextoGiratorio({super.key});

  @override
  State<TextoGiratorio> createState() =>
      _TextoGiratorioState();
}

class _TextoGiratorioState extends State<TextoGiratorio>
    with SingleTickerProviderStateMixin {

  late final AnimationController _controlador;

  @override
  void initState() {
    super.initState();

    _controlador = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controlador,

      child: const Text(
        '¡HOLA, TRIPULANTE!',
        textAlign: TextAlign.center,

        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),

      builder: (context, child) {
        final angulo =
            _controlador.value * 2 * 3.141592653589793;

        return Transform(
          alignment: Alignment.center,

          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angulo),

          child: child,
        );
      },
    );
  }
}

// SEGUNDA PAGINA

class PaginaSalida extends StatelessWidget {
  const PaginaSalida({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE7F6),

      appBar: AppBar(
        title: const Text(
          'SEGUNDA PÁGINA',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              const SizedBox(height: 25),

              const Text(
                'HOLAAAAAAAAAAAAA',
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: Colors.purple,
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 15,
                  ),
                ),

                child: const Text('REGRESAR'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}