import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AuthScreen extends StatefulWidget {
  final void Function(User user) onAuthSuccess;
  const AuthScreen({Key? key, required this.onAuthSuccess}) : super(key: key);

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  String? _avatarUrl;
  bool _isLogin = true;
  String? _error;
  bool _loading = false;

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final auth = AuthService();
      User? user;
      if (_isLogin) {
        user = await auth.signIn(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );
      } else {
        user = await auth.registerWithProfile(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          username: _usernameController.text.trim(),
          avatarUrl: _avatarUrl,
        );
      }
      if (user != null) {
        if (!_isLogin) {
          // Mostrar mensaje de confirmación antes de navegar
          await showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Registro exitoso'),
              content: const Text('¡Usuario registrado correctamente!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Aceptar'),
                ),
              ],
            ),
          );
        }
        widget.onAuthSuccess(user);
      }
    } catch (e) {
      String errorMsg = e.toString();
      if (errorMsg.contains('email-already-in-use')) {
        errorMsg = 'El correo ya está en uso.';
      } else if (errorMsg.contains('invalid-email')) {
        errorMsg = 'El correo es inválido.';
      } else if (errorMsg.contains('weak-password')) {
        errorMsg = 'La contraseña es muy débil.';
      } else if (errorMsg.contains('wrong-password')) {
        errorMsg = 'Contraseña incorrecta.';
      } else if (errorMsg.contains('user-not-found')) {
        errorMsg = 'Usuario no encontrado.';
      }
      setState(() {
        _error = errorMsg;
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isLogin ? 'Iniciar sesión' : 'Registrarse')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!_isLogin) ...[
                  TextFormField(
                    controller: _firstNameController,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                    validator: (v) =>
                        v != null && v.isNotEmpty ? null : 'Campo obligatorio',
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _lastNameController,
                    decoration: const InputDecoration(labelText: 'Apellido'),
                    validator: (v) =>
                        v != null && v.isNotEmpty ? null : 'Campo obligatorio',
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Nombre de usuario',
                    ),
                    validator: (v) =>
                        v != null && v.isNotEmpty ? null : 'Campo obligatorio',
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () async {
                      // Aquí puedes abrir un selector de avatar o imagen
                      // Por simplicidad, solo alternamos entre dos avatares de ejemplo
                      setState(() {
                        _avatarUrl = _avatarUrl == null
                            ? 'https://api.dicebear.com/7.x/bottts/svg?seed=flutter'
                            : null;
                      });
                    },
                    child: CircleAvatar(
                      radius: 32,
                      backgroundImage: _avatarUrl != null
                          ? NetworkImage(_avatarUrl!)
                          : null,
                      child: _avatarUrl == null
                          ? const Icon(Icons.person, size: 32)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Correo electrónico',
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) =>
                      v != null && v.contains('@') ? null : 'Correo inválido',
                  onChanged: (v) {
                    if (_error != null) {
                      setState(() {
                        _error = null;
                      });
                    }
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: 'Contraseña'),
                  obscureText: true,
                  validator: (v) =>
                      v != null && v.length >= 6 ? null : 'Mínimo 6 caracteres',
                ),
                if (!_isLogin) ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _confirmPasswordController,
                    decoration: const InputDecoration(
                      labelText: 'Confirmar contraseña',
                    ),
                    obscureText: true,
                    validator: (v) => v == _passwordController.text
                        ? null
                        : 'Las contraseñas no coinciden',
                  ),
                ],
                const SizedBox(height: 24),
                if (_error != null) ...[
                  Text(_error!, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 12),
                ],
                _loading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: _submit,
                        child: Text(_isLogin ? 'Entrar' : 'Registrarse'),
                      ),
                TextButton(
                  onPressed: () => setState(() => _isLogin = !_isLogin),
                  child: Text(
                    _isLogin
                        ? '¿No tienes cuenta? Regístrate'
                        : '¿Ya tienes cuenta? Inicia sesión',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
