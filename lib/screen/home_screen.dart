import 'package:flutter/material.dart';
import 'package:sa_manutencaoveiculos/controller/veiculo_controller.dart';
import 'package:sa_manutencaoveiculos/model/veiculo_model.dart';
import 'package:sa_manutencaoveiculos/screen/add_veiculo.dart';
import 'package:sa_manutencaoveiculos/screen/list_manutencao.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{
  final VeiculoController _controller = VeiculoController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de veículos"),
      backgroundColor: Colors.deepPurple,
      centerTitle: true,),
      body: FutureBuilder<List<Veiculo>>(
        future: _controller.readVeiculo(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (!snapshot.hasData || snapshot.data!.isEmpty){ 
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.directions_car_filled_outlined,size:80),
                  const SizedBox(height: 16),
                  const Text(
                    "Nenhum Veículo cadastrado",
                    style: TextStyle(fontSize: 16,)
                  ),
                ],
              ),
            );
          }
          final veiculos = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: veiculos.length,
            itemBuilder: (context, i) {
              final veiculo = veiculos[i];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.deepPurple,
                    child: Icon(Icons.directions_car, color: Colors.white),
                  ),
                  title: Text(
                    "${veiculo.marca} ${veiculo.modelo}",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Text("Placa: ${veiculo.placa} | Ano: ${veiculo.ano}"),
                  // Botão na direita indicando que há ações/navegação para aquela linha
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  onTap: () {
                    // Navega direto para a lista de manutenções do veículo selecionado
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (c) => ListVeiculos(veiculo: veiculo),
                      ),
                    ).then((value) => setState(() {})); // Atualiza a tela ao voltar
                  },
              ),
            );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Novo Veículo", style: TextStyle(color: Colors.white)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => const AddVeiculoScreen()),
          ).then((value) => setState(() {})); // Atualiza a tela ao voltar
        },
      ),
    );
  }
}