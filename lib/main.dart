import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Modificada de Clase', // <-- Texto modificado
      theme: ThemeData(
        primarySwatch: Colors.deepPurple, // <-- Color modificado
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usuarioController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String mensajeError = '';

  void iniciarSesion() {
    String usuario = usuarioController.text;
    String password = passwordController.text;

    if (usuario == 'admin' && password == '1234') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BienvenidaPage(usuario: usuario),
        ),
      );
    } else {
      setState(() {
        mensajeError = '¡Las credenciales no coinciden!'; // <-- Texto modificado
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50], // <-- Color modificado
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(24),
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.lock_person, // <-- Icono modificado
                  size: 70,
                  color: Colors.deepPurple, // <-- Color modificado
                ),
                const SizedBox(height: 16),
                const Text(
                  'Acceso al Sistema', // <-- Texto modificado
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),

                TextField(
                  controller: usuarioController,
                  decoration: const InputDecoration(
                    labelText: 'Usuario Registrado', // <-- Texto modificado
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Palabra Secreta', // <-- Texto modificado
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                if (mensajeError.isNotEmpty)
                  Text(
                    mensajeError,
                    style: const TextStyle(color: Colors.redAccent), // <-- Color modificado
                  ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: iniciarSesion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple, // <-- Color modificado
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Entrar'), // <-- Texto modificado
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // <-- Botón nuevo agregado (Actividad)
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Función de recuperación en desarrollo...')),
                    );
                  },
                  child: const Text(
                    '¿Olvidaste tu contraseña?',
                    style: TextStyle(color: Colors.deepPurple), // <-- Color modificado
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Usuario: admin | Contraseña: 1234',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BienvenidaPage extends StatelessWidget {
  final String usuario;

  const BienvenidaPage({super.key, required this.usuario});

  void cerrarSesion(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Control'), // <-- Texto modificado
        backgroundColor: Colors.deepPurple, // <-- Color modificado
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () => cerrarSesion(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple), // <-- Color modificado
              child: Text(
                'Navegación', // <-- Texto modificado
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.home),
              title: Text('Inicio'),
            ),
            const ListTile(
              leading: Icon(Icons.person),
              title: Text('Perfil'),
            ),
            const ListTile(
              leading: Icon(Icons.settings),
              title: Text('Configuración'),
            ),
            // <-- Nueva opción en el menú agregada (Actividad)
            ListTile(
              leading: const Icon(Icons.help_center),
              title: const Text('Soporte y Ayuda'), // <-- Texto modificado
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sección de soporte')),
                );
              },
            ),
            const ListTile(
              leading: Icon(Icons.info),
              title: Text('Acerca de'),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¡Hola de nuevo, $usuario!', // <-- Texto modificado
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple, // <-- Color modificado
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Aquí puedes administrar tu cuenta y ver las novedades.', // <-- Texto modificado
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            const Text(
              'Accesos rápidos:', // <-- Texto modificado
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: const [
                  MenuCard(
                    icono: Icons.person,
                    titulo: 'Mi Perfil', // <-- Texto modificado
                  ),
                  MenuCard(
                    icono: Icons.school,
                    titulo: 'Mis Cursos', // <-- Texto modificado
                  ),
                  MenuCard(
                    icono: Icons.notifications,
                    titulo: 'Avisos', // <-- Texto modificado
                  ),
                  MenuCard(
                    icono: Icons.settings,
                    titulo: 'Opciones', // <-- Texto modificado
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IconData icono;
  final String titulo;

  const MenuCard({
    super.key,
    required this.icono,
    required this.titulo,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.deepPurple[50], // <-- Color modificado
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Acabas de abrir: $titulo'), // <-- Texto modificado
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icono,
              size: 50,
              color: Colors.deepPurple, // <-- Color modificado
            ),
            const SizedBox(height: 12),
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple, // <-- Color modificado
              ),
            ),
          ],
        ),
      ),
    );
  }
}
