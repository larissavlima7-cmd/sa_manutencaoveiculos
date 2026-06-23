import 'package:flutter/material.dart';
import 'package:sa_manutencaoveiculos/controller/veiculo_controller.dart';
import 'package:sa_manutencaoveiculos/model/veiculo_model.dart';

class AddVeiculoScreen extends StatefulWidget {
  const AddVeiculoScreen({super.key});

  @override
  State<AddVeiculoScreen> createState() => _AddVeiculoScreenState();
}

class _AddVeiculoScreenState extends State<AddVeiculoScreen> {
// Chave para validação do formulário
  final _formKey = GlobalKey<FormState>();

  // Controllers para capturar o texto dos inputs
  final _marcaController = TextEditingController();
  final _modeloController = TextEditingController();
  final _anoController = TextEditingController();
  final _placaController = TextEditingController();
  final _kminicialController = TextEditingController();

  final VeiculoController _veiculoController = VeiculoController();

  // Função para processar o salvamento
  void _submitData() async {
      print("Botão clicado! Testando validação...");
    if (_formKey.currentState!.validate()) {
      print("Formulário válido! Tentando salvar...");
      // Criar o objeto Veiculo com os dados do formulário
      final novoVeiculo = Veiculo(
        marca: _marcaController.text.trim(),
        modelo:  _modeloController.text.trim(),
        ano: int.tryParse(_anoController.text.trim()) ?? DateTime.now().year, // Converte o texto em número inteiro
        placa: _placaController.text.trim().toUpperCase(),
        kmInicial: int.tryParse(_kminicialController.text.trim()) ?? 0,
      );

      // Chamar o controller para persistir no SQLite
      bool sucesso = await _veiculoController.createVeiculo(novoVeiculo) > 0;

      if (sucesso) {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Veiculo cadastrado com sucesso!'), backgroundColor: const Color.fromARGB(255, 157, 223, 160)),
        );
        Navigator.pop(context); // Volta para a HomeScreen
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao salvar o veiculo.'), backgroundColor: const Color.fromARGB(255, 241, 88, 88)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cadastrar Novo Veiculo"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        //form para cadastrar novo veiculo
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Campo Marca do Veiculo
              TextFormField(
                controller: _marcaController,
                decoration: InputDecoration(
                  labelText: "Marca do Veiculo",
                  prefixIcon: Icon(Icons.car_repair_sharp),
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Informe a marca do veiculo" : null, //não permite que o campo seja enviado vazio
              ),
              SizedBox(height: 16),

              // Campo Modelo
              TextFormField(
                controller: _modeloController,
                decoration: InputDecoration(
                  labelText: "Modelo do Veículo",
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Informe o modelo do seu veiculo" : null,
              ),
              SizedBox(height: 16),

              // Campo ano
              TextFormField(
                controller: _anoController,
                keyboardType: TextInputType.number,//permite que só números sejam digitados
                decoration: InputDecoration(
                  labelText: "Ano de fabricação do Veículo",
                  prefixIcon: Icon(Icons.date_range),
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? "Informe o ano de fabricação" : null,
              ),
              SizedBox(height: 16),

              // Campo placa
              TextFormField(
                controller: _placaController,
                decoration: InputDecoration(
                  labelText: "Placa do Veículo",
                  prefixIcon: Icon(Icons.directions_car),
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Informe a placa" : null,
              ),
              SizedBox(height: 16),

              // Campo kminicial
              TextFormField(
                controller: _kminicialController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Quilometragem Inicial do Veículo",
                  prefixIcon: Icon(Icons.speed),
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? "Informe a quilometragem inicial" : null,
              ),
              SizedBox(height: 24),

              // Botão de Salvar
              ElevatedButton(
                onPressed: _submitData,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  textStyle: TextStyle(fontSize: 18),
                ),
                child: Text("Salvar Cadastro"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Limpeza dos controllers ao fechar a tela
    _marcaController.dispose();
    _modeloController.dispose();
    _anoController.dispose();
    _placaController.dispose();
    _kminicialController.dispose();
    super.dispose();
  }
}