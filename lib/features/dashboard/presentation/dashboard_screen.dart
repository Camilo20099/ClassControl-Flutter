import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../actividades/presentation/actividades_screen.dart';
import '../../ambientes/presentation/ambientes_screen.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../auth/presentation/login_screen.dart';
import '../../competencias/presentation/competencias_screen.dart';
import '../../fichas/presentation/fichas_screen.dart';
import '../../instructores/presentation/instructores_screen.dart';
import '../../programas/presentation/programas_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  static const route = '/dashboard';

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final rol = auth.user?.rol ?? 'Aprendiz';

    final modules = [
      _ModuleTile('Instructores', Icons.school, const InstructoresScreen(), ['Administrador']),
      _ModuleTile('Actividades', Icons.assignment_turned_in_outlined, const ActividadesScreen(), ['Administrador', 'Instructor']),
      _ModuleTile('Fichas', Icons.badge_outlined, const FichasScreen(), ['Administrador', 'Instructor']),
      _ModuleTile('Programas', Icons.menu_book_outlined, const ProgramasScreen(), ['Administrador']),
      _ModuleTile('Ambientes', Icons.apartment_outlined, const AmbientesScreen(), ['Administrador', 'Instructor']),
      _ModuleTile('Competencias', Icons.psychology_alt_outlined, const CompetenciasScreen(), ['Administrador', 'Instructor']),
    ];

    final visible = modules.where((m) => m.roles.contains(rol)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ClassControl - Dashboard'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthProvider>().logout();
              Navigator.pushNamedAndRemoveUntil(context, LoginScreen.route, (_) => false);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bienvenido ${auth.user?.nombre ?? ''} (${auth.user?.rol ?? 'Sin rol'})',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: visible.length,
                itemBuilder: (_, index) {
                  final module = visible[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => module.screen),
                    ),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(module.icon, size: 40),
                            const SizedBox(height: 8),
                            Text(module.title,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 4),
                            const Text('Gestionar', style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleTile {
  _ModuleTile(this.title, this.icon, this.screen, this.roles);

  final String title;
  final IconData icon;
  final Widget screen;
  final List<String> roles;
}
