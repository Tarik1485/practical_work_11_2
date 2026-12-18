import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../auth/presentation/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Захищений кабінет'),
        actions: [
          IconButton(
            tooltip: 'Вийти',
            onPressed: () async {
              await context.read<AuthProvider>().logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.verified_user,
                      size: 76,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Ви успішно авторизовані!',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Токен доступу збережений у захищеному сховищі. '
                      'Для мережевих запитів використовується Dio.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    const Divider(),
                    const ListTile(
                      leading: Icon(Icons.security),
                      title: Text('Secure Storage'),
                      subtitle: Text('Захищене збереження токена'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.http),
                      title: Text('Dio Interceptors'),
                      subtitle: Text('Авторизація, логування та помилки'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.remember_me),
                      title: Text('Remember me'),
                      subtitle: Text('Відновлення збереженої сесії'),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () async {
                        await context.read<AuthProvider>().logout();
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('Вийти з акаунта'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
