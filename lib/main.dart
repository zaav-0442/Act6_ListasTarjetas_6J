import 'package:flutter/material.dart';

void main() => runApp(AppPizzeria());

class AppPizzeria extends StatelessWidget {
  const AppPizzeria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home : Pizzas(),
    );
  }
} // Fin AppPizzeria

class Pizzas extends StatelessWidget {
  const Pizzas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '6°J - Freddy Fazbear\'s Pizzeria',
          style: TextStyle(
            color: Colors.white70, 
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif', // Un toque más clásico/misterioso
          ),
        ),
        centerTitle: true,
        // Color marrón oscuro profundo (inspirado en Freddy)
        backgroundColor: const Color.fromARGB(255, 129, 82, 54), 
        elevation: 10,
        // Icono de menú o restaurante a la izquierda
        leading: IconButton(
          icon: const Icon(Icons.restaurant_menu, color: Color.fromARGB(255, 173, 149, 12)), // Dorado/Golden Freddy
          onPressed: () {
            // Acción para el menú
          },
        ),
        // Iconos de acción a la derecha
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam, color: Colors.white70), // Cámaras de seguridad
            onPressed: () {
              // Lógica para ver las cámaras
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_active, color: Colors.white70), // Alerta de movimiento
            onPressed: () {
              // Lógica de alertas
            },
          ),
        ],
      ),

      body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              // Llamamos a nuestra función para crear 3 tarjetas
              crearTarjeta('Juan Pérez', 'Cajero', 'https://raw.githubusercontent.com/zaav-0442/Im-genes-Flutter-6J-11-02-2026/refs/heads/main/465138155_8600709303311905_3332836234848736846_n.jpg'),
              crearTarjeta('María García', 'Mesera', 'https://raw.githubusercontent.com/zaav-0442/Im-genes-Flutter-6J-11-02-2026/refs/heads/main/nuestro-personal-te-espera.jpg'),
              crearTarjeta('Alex Torres', 'Mesero', 'https://raw.githubusercontent.com/zaav-0442/Im-genes-Flutter-6J-11-02-2026/refs/heads/main/image.png'),
            ],
          ),
        ),
    );
  }
}

Widget crearTarjeta(String titulo, String subtitulo, String urlImagen) {
  return Card(
    color: Colors.grey[850], // Fondo gris oscuro solicitado
    margin: const EdgeInsets.symmetric(vertical: 8.0),
    child: ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(urlImagen), // Imagen desde la red
      ),
      title: Text(
        titulo,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        subtitulo,
        style: const TextStyle(color: Colors.white70),
      ),
      trailing: const Icon(
        Icons.favorite_border,
        color: Color.fromARGB(255, 223, 114, 190), // Ícono gris claro
      ),
    ),
  );
}