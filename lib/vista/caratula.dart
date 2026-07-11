import 'package:flutter/material.dart';

class Caratula extends StatelessWidget {
  const Caratula({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFE8F5E9), // Verde pastel muy claro
            Color(0xFFC8E6C9), // Verde pastel claro
            Color(0xFFA5D6A7), // Verde pastel medio
          ],
        ),
      ),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Logo con sombra y borde decorativo
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2E7D32).withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Image.network(
                  'https://srvcas.espe.edu.ec/authenticationendpoint/images/Espe-Angular-Logo.png',
                  width: 300,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.school, size: 100, color: Color(0xFF388E3C));
                  },
                ),
              ),
              const SizedBox(height: 50),
              // Tarjeta de información
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 30),
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: const Color(0xFF66BB6A),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF43A047).withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Icono decorativo
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFF81C784).withOpacity(0.3),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 50,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Nombre:',
                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFF558B2F),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Danilo Josué Tapia Condorcana',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 25),
                    // Divisor decorativo
                    Container(
                      height: 3,
                      width: 100,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFA5D6A7),
                            Color(0xFF66BB6A),
                            Color(0xFFA5D6A7),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4CAF50),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF388E3C).withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Text(
                        'Nivel: Sexto',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Decoración inferior
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDecorativeCircle(const Color(0xFF81C784), 12),
                  const SizedBox(width: 10),
                  _buildDecorativeCircle(const Color(0xFF66BB6A), 16),
                  const SizedBox(width: 10),
                  _buildDecorativeCircle(const Color(0xFF4CAF50), 20),
                  const SizedBox(width: 10),
                  _buildDecorativeCircle(const Color(0xFF66BB6A), 16),
                  const SizedBox(width: 10),
                  _buildDecorativeCircle(const Color(0xFF81C784), 12),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDecorativeCircle(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.5),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
}
