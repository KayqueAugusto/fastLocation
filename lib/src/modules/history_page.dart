import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../storage/hive_boxes.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box(HiveBoxes.history);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico'),
        actions: [
          IconButton(
            tooltip: 'Limpar histórico',
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await box.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Histórico limpo')),
              );
              // não precisa voltar; a tela atualiza sozinha pelo listenable()
            },
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<dynamic> b, _) {
          // lê os itens SEMPRE que a box mudar
          final items = b.values.cast<Map>().toList().reversed.toList();

          if (items.isEmpty) {
            return const Center(child: Text('Sem histórico ainda'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemCount: items.length,
            itemBuilder: (_, i) {
              final m = items[i];
              return Card(
                child: ListTile(
                  title: Text('${m['logradouro']}, ${m['bairro']}'),
                  subtitle: Text(
                    '${m['localidade']}/${m['uf']} • CEP: ${m['cep']}',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
