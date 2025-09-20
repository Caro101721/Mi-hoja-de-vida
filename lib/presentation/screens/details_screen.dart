import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailsScreen extends StatelessWidget {
  static const String name = '/details';
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Hoja de Vida"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            }
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ListTile(
            leading: const CircleAvatar(
              radius: 35,
              backgroundImage: AssetImage("assets/images/fotoCedula.jpeg"),
            ),
            title: Text(
              "Pablo Caro Gonzalez",
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              "Estudiante de Ingeniería de Software",
              style: textTheme.bodyMedium,
            ),
          ),

          //Correo
          const Divider(),
          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: Text(
              "Correo",
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text("carogonzalezpablo@gmail.com"),
          ),

          //Teléfono
          ListTile(
            leading: const Icon(Icons.phone_outlined),
            title: Text(
              "Teléfono",
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text("305 277 6036"),
          ),

          //Ubicación
          ListTile(
            leading: const Icon(Icons.location_on_outlined),
            title: Text(
              "Ubicación",
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text("Carepa, Antioquia - Colombia"),
          ),

          //Cédula
          ListTile(
            leading: const Icon(Icons.badge_outlined),
            title: Text(
              "Cédula",
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text("1.011.510.889"),
          ),

          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),

          // Sobre mí
          Text(
            "Sobre mí",
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Soy estudiante de Ingenieria en Software con conocimiento en desarrollo web y móvil. Me considero un alumno disciplinado, adaptable y con gran interés en adquirir experiencia práctica en el área de tecnología.",
          ),

          const SizedBox(height: 20),

          // Experiencia
          Text(
            "Experiencia",
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          const Text("- Manipulación de carnes frías"),
          const Text("- Repartidor"),
          const Text("- Atención al cliente"),
          const Text("- Ayudante de construcción"),

          const SizedBox(height: 20),

          // Habilidades
          Text(
            "Habilidades",
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          const Text("- Trabajo en equipo"),
          const Text("- Comunicación efectiva"),
          const Text("- Adaptabilidad"),
          const Text("- Flutter / Dart"),

          const SizedBox(height: 20),

          //Referencias
          Text(
            "Referencias",
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          const Text("- Moises Jahir Caro Gonzalez - 314 549 9624"),
          const Text("- Hedis Eresbey Gonzalez Monsalave - 312 829 2851"),
          const Text("- Dolly Del Carmen Monsalve Gutierrez - 310 441 6366"),
        ],
      ),
    );
  }
}
