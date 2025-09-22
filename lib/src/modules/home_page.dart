import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../storage/hive_boxes.dart';
import 'cep/viacep_repository.dart';
import '../stores/home_store.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _cepCtrl = TextEditingController();
  final _ufCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _streetCtrl = TextEditingController();

  final _repo = ViaCepRepository();
  final store = HomeStore();

  Future<void> _buscarCep() async {
    store
      ..setError(null)
      ..setLoadingCep(true)
      ..setByAddr(const []); // limpa lista

    try {
      final cep = _cepCtrl.text;
      final res = await _repo.getByCep(cep);

      // salva no Hive
      final box = Hive.box(HiveBoxes.history);
      await box.add({
        'cep': res['cep'] ?? '',
        'logradouro': res['logradouro'] ?? '',
        'bairro': res['bairro'] ?? '',
        'localidade': res['localidade'] ?? '',
        'uf': res['uf'] ?? '',
        'ts': DateTime.now().toIso8601String(),
      });

      store.setByCep(res);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Item salvo no histórico')));
      }
    } catch (e) {
    // mostra "Busca não encontrada" quando vier do repo
    final msg = e.toString().contains('Busca não encontrada')
        ? 'Busca não encontrada'
        : 'Falha de rede. Verifique sua conexão.';
    store.setError(msg);
    store.clearByCep(); // garante que o card de CEP suma
  } finally {
    store.setLoadingCep(false);
  }
}

  Future<void> _buscarEndereco() async {
    store
      ..setError(null)
      ..setLoadingAddr(true)
      ..clearByCep(); // limpa card

    try {
      final list = await _repo.searchByAddress(
        uf: _ufCtrl.text,
        city: _cityCtrl.text,
        street: _streetCtrl.text,
      );
      store.setByAddr(list);

      if (list.isEmpty && mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Nenhum endereço encontrado')));
      } else {
        // salva o primeiro opcionalmente
        final m = list.first;
        final box = Hive.box(HiveBoxes.history);
        await box.add({
          'cep': m['cep'] ?? '',
          'logradouro': m['logradouro'] ?? '',
          'bairro': m['bairro'] ?? '',
          'localidade': m['localidade'] ?? '',
          'uf': m['uf'] ?? '',
          'ts': DateTime.now().toIso8601String(),
        });
      }
    } catch (e) {
    final msg = e.toString().contains('Busca não encontrada')
        ? 'Busca não encontrada'
        : 'Falha de rede. Verifique sua conexão.';
    store.setError(msg);
    store.setByAddr(const []);
  } finally {
    store.setLoadingAddr(false);
  }
}

  Future<void> _openInMaps(Map<String, dynamic> m) async {
    final logradouro = (m['logradouro'] ?? '').toString();
    final bairro = (m['bairro'] ?? '').toString();
    final cidade = (m['localidade'] ?? '').toString();
    final uf = (m['uf'] ?? '').toString();

    final query =
        [logradouro, bairro, '$cidade - $uf'].where((p) => p.trim().isNotEmpty).join(', ');
    if (query.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Endereço incompleto para abrir no Maps')),
      );
      return;
    }

    final url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(query)}');
    final ok = await launchUrl(url, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Não foi possível abrir o Maps')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // reação visual a erros
    return Scaffold(
      appBar: AppBar(title: const Text('FastLocation')),
      body: Observer(builder: (_) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final err = store.error;
          if (err != null && mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
            store.setError(null); // limpa pra não repetir
          }
        });

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ===== CEP =====
              TextField(
                controller: _cepCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'CEP (apenas números)',
                  border: OutlineInputBorder(),
                  hintText: 'Ex: 01001000',
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: store.loadingCep ? null : _buscarCep,
                child: Text(store.loadingCep ? 'Buscando...' : 'Buscar CEP'),
              ),
              const SizedBox(height: 12),
              if (store.byCep != null)
                Card(
                  child: ListTile(
                    title: Text(store.byCep!.title),
                    subtitle: Text(store.byCep!.subtitle),
                    trailing: IconButton(
                      icon: const Icon(Icons.map_outlined),
                      onPressed: () => _openInMaps(store.byCep!.data),
                    ),
                  ),
                ),

              const SizedBox(height: 24),

              // ===== Endereço =====
              Row(
                children: [
                  SizedBox(
                    width: 80,
                    child: TextField(
                      controller: _ufCtrl,
                      textCapitalization: TextCapitalization.characters,
                      decoration:
                          const InputDecoration(labelText: 'UF', border: OutlineInputBorder()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _cityCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Cidade',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _streetCtrl,
                decoration: const InputDecoration(
                  labelText: 'Logradouro (rua, av...)',
                  border: OutlineInputBorder(),
                  hintText: 'Ex: Praça da Sé',
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: store.loadingAddr ? null : _buscarEndereco,
                child:
                    Text(store.loadingAddr ? 'Buscando endereços...' : 'Buscar por Endereço'),
              ),
              const SizedBox(height: 12),

              if (store.byAddr.isNotEmpty)
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: store.byAddr.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) {
                    final a = store.byAddr[i];
                    return Card(
                      child: ListTile(
                        title: Text(a.title),
                        subtitle: Text(a.subtitle),
                        trailing: IconButton(
                          icon: const Icon(Icons.map_outlined),
                          onPressed: () => _openInMaps(a.data),
                        ),
                      ),
                    );
                  },
                ),

              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/history'),
                child: const Text('Histórico'),
              ),
            ],
          ),
        );
      }),
    );
  }
}
