import 'package:flutter/material.dart';
import 'pix_screen.dart';
import 'edit_saldo_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double saldoConta = 1200.50;
  double saldoCartao = 800.00;

  void _editarSaldo() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditSaldoScreen(
          saldoConta: saldoConta,
          saldoCartao: saldoCartao,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        saldoConta = result['saldoConta'];
        saldoCartao = result['saldoCartao'];
      });
    }
  }

  void _abrirPix() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PixScreen(saldo: saldoConta)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nubank Simulator"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(onPressed: _editarSaldo, icon: const Icon(Icons.edit))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Saldo da Conta: R\$ ${saldoConta.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text("Saldo do Cartão: R\$ ${saldoCartao.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _abrirPix,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
              child: const Text("Fazer Pix"),
            ),
          ],
        ),
      ),
    );
  }
}