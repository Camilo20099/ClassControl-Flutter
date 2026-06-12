import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/validators.dart';
import '../../dashboard/presentation/dashboard_screen.dart';
import 'auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const route = '/register';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombresCtrl = TextEditingController();
  final _apellidosCtrl = TextEditingController();
  final _identificacionCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();
  final _usernameCtrl = TextEditingController();
  final _claveCtrl = TextEditingController();
  final _profesionCtrl = TextEditingController();
  final _nivelCtrl = TextEditingController(text: 'Tecnólogo');
  DateTime _fechaNacimiento = DateTime(2000, 1, 1);
  String _rol = 'Aprendiz';

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de usuario')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: _text(_nombresCtrl, 'Nombres')),
                          const SizedBox(width: 12),
                          Expanded(child: _text(_apellidosCtrl, 'Apellidos')),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _text(_identificacionCtrl, 'Identificación', numeric: true)),
                          const SizedBox(width: 12),
                          Expanded(child: _text(_correoCtrl, 'Correo', email: true)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _text(_telefonoCtrl, 'Teléfono', numeric: true)),
                          const SizedBox(width: 12),
                          Expanded(child: _text(_direccionCtrl, 'Dirección')),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _text(_usernameCtrl, 'Usuario')),
                          const SizedBox(width: 12),
                          Expanded(child: _text(_claveCtrl, 'Contraseña', password: true)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _text(_profesionCtrl, 'Profesión')),
                          const SizedBox(width: 12),
                          Expanded(child: _text(_nivelCtrl, 'Nivel educativo')),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _rol,
                              decoration: const InputDecoration(labelText: 'Rol'),
                              items: const [
                                DropdownMenuItem(value: 'Administrador', child: Text('Administrador')),
                                DropdownMenuItem(value: 'Instructor', child: Text('Instructor')),
                                DropdownMenuItem(value: 'Aprendiz', child: Text('Aprendiz')),
                              ],
                              onChanged: (v) => setState(() => _rol = v ?? 'Aprendiz'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: InkWell(
                              onTap: _pickDate,
                              child: InputDecorator(
                                decoration: const InputDecoration(labelText: 'Fecha de nacimiento'),
                                child: Text(DateFormat('yyyy-MM-dd').format(_fechaNacimiento)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (auth.error != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(auth.error!, style: const TextStyle(color: Colors.red)),
                        ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: auth.loading
                              ? null
                              : () async {
                                  if (!(_formKey.currentState?.validate() ?? false)) return;
                                  final ok = await context.read<AuthProvider>().register({
                                    'nombres': _nombresCtrl.text.trim(),
                                    'apellidos': _apellidosCtrl.text.trim(),
                                    'identificacion': _identificacionCtrl.text.trim(),
                                    'fecha_Nacimiento': DateFormat('yyyy-MM-dd').format(_fechaNacimiento),
                                    'correo': _correoCtrl.text.trim(),
                                    'telefono': _telefonoCtrl.text.trim(),
                                    'direccion': _direccionCtrl.text.trim(),
                                    'username': _usernameCtrl.text.trim(),
                                    'nivel_Educativo': _nivelCtrl.text.trim(),
                                    'profesion': _profesionCtrl.text.trim(),
                                    'clave': _claveCtrl.text.trim(),
                                    'rol': _rol,
                                  });
                                  if (!context.mounted) return;
                                  if (ok) {
                                    Navigator.pushNamedAndRemoveUntil(
                                      context,
                                      DashboardScreen.route,
                                      (_) => false,
                                    );
                                  }
                                },
                          child: auth.loading
                              ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                              : const Text('Crear cuenta'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _text(
    TextEditingController controller,
    String label, {
    bool numeric = false,
    bool email = false,
    bool password = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: password,
      keyboardType: numeric ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(labelText: label),
      validator: (value) {
        if (email) return Validators.email(value);
        if (numeric) return Validators.numeric(value, campo: label);
        if (password) return Validators.minLength(value, 6, campo: label);
        return Validators.requiredField(value, campo: label);
      },
    );
  }

  Future<void> _pickDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _fechaNacimiento,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (selected != null) {
      setState(() => _fechaNacimiento = selected);
    }
  }
}
