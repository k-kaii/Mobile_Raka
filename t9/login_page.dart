import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _pwController = TextEditingController();
  final _confirmController = TextEditingController();
  final _auth = FirebaseAuth.instance;

  bool _isRegister = false; // false = mode Login, true = mode Register
  bool _hidePw = true;
  bool _hideConfirm = true;
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _pwController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  // ---------- Validator ----------
  String? _validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email tidak boleh kosong';
    final regex = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
    if (!regex.hasMatch(v)) return 'Format email tidak valid';
    return null;
  }

  String? _validatePassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password tidak boleh kosong';
    if (!_isRegister) return null; // saat login cukup tidak kosong
    if (v.length < 8) return 'Password minimal 8 karakter';
    if (!RegExp(r'[0-9]').hasMatch(v)) return 'Password harus mengandung angka';
    if (!RegExp(r'[A-Za-z]').hasMatch(v)) return 'Password harus mengandung huruf';
    return null;
  }

  String? _validateConfirm(String? value) {
    if (value != _pwController.text) return 'Konfirmasi password tidak sama';
    return null;
  }

  // ---------- Aksi ----------
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final messenger = ScaffoldMessenger.of(context);
    setState(() => _loading = true);

    try {
      if (_isRegister) {
        await _auth.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _pwController.text,
        );
        // Firebase otomatis login setelah register, jadi kita logout
        // supaya user diarahkan kembali ke halaman login.
        await _auth.signOut();
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Registrasi berhasil! Silakan login.'),
            backgroundColor: Colors.green,
          ),
        );
        if (mounted) {
          setState(() {
            _isRegister = false;
            _pwController.clear();
            _confirmController.clear();
          });
        }
      } else {
        await _auth.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _pwController.text,
        );
      }
    } on FirebaseAuthException catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(_errorMessage(e)),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _errorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email atau password salah';
      case 'email-already-in-use':
        return 'Email sudah terdaftar';
      case 'weak-password':
        return 'Password terlalu lemah';
      case 'invalid-email':
        return 'Format email tidak valid';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet';
      default:
        return e.message ?? (_isRegister ? 'Register gagal' : 'Login gagal');
    }
  }

  void _switchMode() {
    setState(() {
      _isRegister = !_isRegister;
      _pwController.clear();
      _confirmController.clear();
      _formKey.currentState?.reset();
    });
  }

  // ---------- UI ----------
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: scheme.primaryContainer,
                          child: Icon(
                            _isRegister
                                ? Icons.person_add_alt_1
                                : Icons.lock_outline,
                            size: 32,
                            color: scheme.primary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _isRegister ? 'Buat Akun' : 'Selamat Datang',
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _isRegister
                              ? 'Daftar untuk mulai menggunakan aplikasi'
                              : 'Silakan login untuk melanjutkan',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                        const SizedBox(height: 24),

                        // Email
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: _validateEmail,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email_outlined),
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Password
                        TextFormField(
                          controller: _pwController,
                          obscureText: _hidePw,
                          textInputAction: _isRegister
                              ? TextInputAction.next
                              : TextInputAction.done,
                          onFieldSubmitted: (_) {
                            if (!_isRegister) _submit();
                          },
                          validator: _validatePassword,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: const Icon(Icons.lock_outline),
                            border: const OutlineInputBorder(),
                            helperText: _isRegister
                                ? 'Minimal 8 karakter, kombinasi huruf & angka'
                                : null,
                            suffixIcon: IconButton(
                              icon: Icon(_hidePw
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                              onPressed: () =>
                                  setState(() => _hidePw = !_hidePw),
                            ),
                          ),
                        ),

                        // Konfirmasi password (hanya saat register)
                        if (_isRegister) ...[
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _confirmController,
                            obscureText: _hideConfirm,
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) => _submit(),
                            validator: _validateConfirm,
                            decoration: InputDecoration(
                              labelText: 'Konfirmasi Password',
                              prefixIcon: const Icon(Icons.lock_reset),
                              border: const OutlineInputBorder(),
                              suffixIcon: IconButton(
                                icon: Icon(_hideConfirm
                                    ? Icons.visibility_off
                                    : Icons.visibility),
                                onPressed: () => setState(
                                    () => _hideConfirm = !_hideConfirm),
                              ),
                            ),
                          ),
                        ],

                        const SizedBox(height: 24),

                        // Tombol utama
                        SizedBox(
                          height: 48,
                          child: FilledButton(
                            onPressed: _loading ? null : _submit,
                            child: _loading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2.5),
                                  )
                                : Text(_isRegister ? 'Register' : 'Login'),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Ganti mode
                        TextButton(
                          onPressed: _loading ? null : _switchMode,
                          child: Text(
                            _isRegister
                                ? 'Sudah punya akun? Login'
                                : 'Belum punya akun? Register',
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
      ),
    );
  }
}