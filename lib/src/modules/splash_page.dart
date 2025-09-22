import 'package:flutter/material.dart';
import 'cep/viacep_repository.dart';
import '../routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scale = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack);

    // ✅ chama a função correta
    _start();
  }

  // ✅ existe apenas UMA _start()
  Future<void> _start() async {
    _ctrl.forward();

    // TESTE HTTP: ViaCEP
    try {
      final repo = ViaCepRepository();
      final data = await repo.getByCep('01001000'); // Praça da Sé, SP
      // ignore: avoid_print
      print('ViaCEP OK: $data');
    } catch (e) {
      // ignore: avoid_print
      print('ViaCEP ERRO: $e');
    }

    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: _scale,
          child: const Text(
            'FastLocation',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}
