import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TelaSelecao(),
  ));
}

// Widget auxiliar para os círculos das imagens
Widget buildCirculo(String imagem, double tamanho) {
  return Container(
    height: tamanho,
    width: tamanho,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Colors.grey.shade300, width: 3),
    ),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Image.asset("assets/images/$imagem"),
    ),
  );
}

class TelaSelecao extends StatelessWidget {
  const TelaSelecao({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pedra, Papel, Tesoura", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFFFF4848), // Vermelho do Figma
      ),
      body: Column(
        children: [
          const SizedBox(height: 50),
          buildCirculo("padrao.png", 150),
          const Padding(
            padding: EdgeInsets.only(top: 15),
            child: Text("Escolha do APP", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TelaResultado())),
                child: buildCirculo("pedra.png", 90),
              ),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TelaResultado())),
                child: buildCirculo("papel.png", 90),
              ),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TelaResultado())),
                child: buildCirculo("tesoura.png", 90),
              ),
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class TelaResultado extends StatelessWidget {
  const TelaResultado({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pedra, Papel, Tesoura", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFFFF4848),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                buildCirculo("papel.png", 130), // Simulação
                const Text("Escolha do APP", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Column(
              children: [
                buildCirculo("pedra.png", 130), // Simulação
                const Text("Sua Escolha", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Column(
              children: [
                Image.asset("assets/images/perder.png", height: 80),
                const Text("Você Perdeu!", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text("Jogar novamente", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}