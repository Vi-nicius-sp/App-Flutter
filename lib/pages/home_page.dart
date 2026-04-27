import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';

class HomePage extends StatelessWidget {
  final AuthController authController;

  const HomePage({
    super.key,
    required this.authController,
  });

  @override
  Widget build(BuildContext context) {
    final user = authController.currentUser;
    final email = user?.email ?? '';

    //  MENSAGEM PERSONALIZADA
    final mensagem = email.contains('professor')
        ? 'Bem-vindo professor! 👨‍🏫'
        : 'Bem-vindo aluno! 🎓';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Área protegida'),
        actions: [
          IconButton(
            onPressed: authController.logout,
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Center(
        child: Card(
          elevation: 4,
          margin: const EdgeInsets.all(24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.verified_user, size: 64),
                const SizedBox(height: 16),

                Text(
                  'Olá, ${user?.name}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  mensagem,
                  style: const TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}