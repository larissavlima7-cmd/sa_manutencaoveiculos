import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sa_manutencaoveiculos/controller/manutencao_controller.dart';
import 'package:sa_manutencaoveiculos/model/manutencao_model.dart';
import 'package:sa_manutencaoveiculos/model/veiculo_model.dart';

class AddManutencaoScreen extends StatefulWidget {
  final Veiculo veiculo;
  const AddManutencaoScreen({super.key, required this.veiculo});

  @override
  State<AddManutencaoScreen> createState() => _AddManutencaoScreenState();
}

class _AddManutencaoScreenState extends State<AddManutencaoScreen> {
  // FORMULÁRIO DE CADASTRO DE SERVIÇO
  final _formKey = GlobalKey<FormState>(); // permite as validações do formulário
  final _manutencaoController = ManutencaoController(); // permite a conexão com o BD

  // Controladores de texto para capturar os inputs com segurança
  final _tipoServicoController = TextEditingController();
  final _kmManutencaoController = TextEditingController();
  final _custoController = TextEditingController();
  final _obsController = TextEditingController();

  DateTime _selectedDate = DateTime.now();

  // método para abrir a Seleção de Data
  void _dataSelecionada(BuildContext context) async {
    // permite abrir um calendário na tela (função nativa de widget de calendário)
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(), // Permite registrar manutenções retroativas se necessário
      lastDate: DateTime(2028),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked; // modifico a _selectedDate para a Data Selecionada
      });
    }
  }

  // método para salvar a manutenção no Banco de Dados
  void _salvarManutencao() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save(); //Salva os Valores do Formulário

      //Correção de Data para banco de dados, para o formato ISO8601
      final DateTime dataFinal = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day
      );
      
      final novaManutencao = Manutencao(
        veiculoId: widget.veiculo.id!, // Vincula o ID do veículo atual
        tipoServico: _tipoServicoController.text,
        data: dataFinal.toIso8601String(),
        kmManutencao: int.tryParse(_kmManutencaoController.text) ?? 0,
        custo: double.tryParse(_custoController.text) ?? 0.0,
        obs: _obsController.text.isEmpty ? "Sem observações" : _obsController.text,
      );

      try {
        // Envia para o controlador salvar no SQLite
        await _manutencaoController.salvarManutencao(novaManutencao);

        if (mounted) { // vai evitar erros se o usuário mudar de tela antes da ação terminar
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Manutenção cadastrada com sucesso!")),
          );
          // Fecha a tela e retorna true para sinalizar que a listagem precisa ser atualizada
          Navigator.pop(context, true);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Erro ao salvar manutenção: $e")),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    // vai evitar vazar a memoria
    _tipoServicoController.dispose();
    _kmManutencaoController.dispose();
    _custoController.dispose();
    _obsController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final DateFormat dataFormatada = DateFormat("dd/MM/yyyy");
    return Scaffold(
      appBar: AppBar(
        title: Text("Nova Manutenção - ${widget.veiculo.modelo}"),//puxa as informações sobre o veiculo
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Campo Tipo de Serviço
              TextFormField(
                controller: _tipoServicoController,
                decoration: const InputDecoration(
                  labelText: "Tipo de Serviço",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.build),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Campo deve ser preenchido" : null,
              ),
              const SizedBox(height: 16),
  
                // Campo KM da Manutenção
              TextFormField(
                controller: _kmManutencaoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Quilometragem no momento (KM)",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.speed),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Informe a quilometragem atual" : null,
              ),
              const SizedBox(height: 16),

              // Campo Custo
              TextFormField(
                controller: _custoController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Custo total (R\$)",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Informe o custo do serviço" : null,
              ),
              const SizedBox(height: 16),

              // Seletor de Data estilizado
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Data: ${dataFormatada.format(_selectedDate)}",//pega o padrão estabelecido lá em cima
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => _dataSelecionada(context),
                        icon: const Icon(Icons.calendar_month),
                        label: const Text("Selecionar Data"),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Campo Observação
              TextFormField(
                controller: _obsController,
                decoration: const InputDecoration(
                  labelText: "Observação",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.comment),
                ),
                maxLines: 5,
              ),
              const SizedBox(height: 24),

              // Botão Salvar
              ElevatedButton(
                onPressed: _salvarManutencao,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  "Salvar Registro",
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}