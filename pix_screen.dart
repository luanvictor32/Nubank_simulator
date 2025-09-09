import 'package:flutter/material.dart';

class PixScreen extends StatefulWidget {
  final double saldo;

  const PixScreen({super.key, required this.saldo});

  @override
  State<PixScreen> createState() => _PixScreenState();
}

class _PixScreenState extends State<PixScreen> {
  final TextEditingController _valorController = TextEditingController();
  final TextEditingController _destinoController = TextEditingController();

  void _enviarPix() {
    final valor = double.tryParse(_valorController.text);
    final destino = _destinoController.text;

    if (valor != null && valor > 0 && destino.isNotEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Pix Enviado"),
          content: Text(
              "Você enviou R\$ ${valor.toStringAsFixed(2)} para $destino.\nSaldo atualizado: R\$ ${(widget.saldo - valor).toStringAsFixed(2)}"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fazer Pix"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _valorController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Valor do Pix"),
            ),
            TextField(
              controller: _destinoController,
              decoration: const InputDecoration(labelText: "Destinatário"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _enviarPix,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
              child: const Text("Enviar Pix"),
            )
          ],
        ),
      ),
    );
  }
}