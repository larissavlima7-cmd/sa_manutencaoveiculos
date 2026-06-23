import 'package:flutter/material.dart';
import 'package:sa_manutencaoveiculos/controller/manutencao_controller.dart';
import 'package:sa_manutencaoveiculos/model/manutencao_model.dart';
import 'package:sa_manutencaoveiculos/model/veiculo_model.dart';
import 'package:sa_manutencaoveiculos/screen/add_manutencao.dart';

class ListVeiculos extends StatefulWidget {
  final Veiculo veiculo; // Recebe o veículo vindo da HomeScreen

  const ListVeiculos({super.key, required this.veiculo});

  @override
  State<ListVeiculos> createState() => _ListVeiculosState();
}

class _ListVeiculosState extends State<ListVeiculos> {
  final ManutencaoController _manutencaoController = ManutencaoController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Manutenções: ${widget.veiculo.modelo}"),
        backgroundColor: Colors.deepPurple,
      ),
      body: FutureBuilder<List<Manutencao>>(
        // Busca no banco apenas as manutenções deste veículo específico
        future: _manutencaoController.listarManutencao(widget.veiculo.id!),
        builder: (context, snapshot) {
          // Enquanto carrega os dados do SQLite
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Se não houver dados ou a lista estiver vazia
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.build_circle_outlined, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  const Text(
                    "Nenhuma manutenção registada.",
                    style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          }

          final manutencoes = snapshot.data!;

          // Lista de manutenções encontradas
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: manutencoes.length,
            itemBuilder: (context, i) {
              final manutencao = manutencoes[i];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ExpansionTile(
                  leading: const Icon(Icons.handyman, color: Colors.deepPurple),
                  title: Text(
                    manutencao.tipoServico,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Text("Data: ${manutencao.data} | Custo: R\$ ${manutencao.custo.toStringAsFixed(2)}"),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          "Quilometragem: ${manutencao.kmManutencao} KM",
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Observações:",
                          style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          manutencao.obs,
                          style: const TextStyle(fontSize: 15, fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      // Botão para abrir o ecrã de adicionar nova manutenção
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddManutencaoScreen(veiculo: widget.veiculo), // Passa o veículo atual
            ),
          ).then((value) {
            // Se a tela de cadastro retornar "true", atualiza a listagem automaticamente
            if (value == true) {
              setState(() {});
            }
          });
        },
      ),
    );
  }
}