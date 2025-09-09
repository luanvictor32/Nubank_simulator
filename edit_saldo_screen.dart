import 'package:flutter/material.dart';

class EditSaldoScreen extends StatefulWidget {
  final double saldoConta;
  final double saldoCartao;

  const EditSaldoScreen(
      {super.key, required this.saldoConta, required this.saldoCartao});

  @override
  State<EditSaldoScreen> createState() => _EditSaldoScreenState();
}

class _EditSaldoScreenState extends State<EditSaldoScreen> {
  late TextEditingController _contaController;
  late TextEditingController _cartaoController;

  @override
  void initState() {
    super.initState();
    _contaController =
        TextEditingController(text: widget.saldoConta.toStringAsFixed(2));
    _cartaoController =
        TextEditingController(text: widget.saldoCartao.toStringAsFixed(2));
  }

  void _salvar() {
    Navigator.pop(context, {
      'saldoConta': double.tryParse(_contaController.text) ?? widget.saldoConta,
      'saldoCartao':
          double.tryParse(_cartaoController.text) ?? widget.saldoCartao,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Editar Saldos"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _contaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Saldo Conta"),
            ),
            TextField(
              controller: _cartaoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Saldo Cartão"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _salvar,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
              child: const Text("Salvar"),
            )
          ],
        ),
      ),
    );
  }
}