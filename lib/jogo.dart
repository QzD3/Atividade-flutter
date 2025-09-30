import 'dart:async';
import 'dart:math';
import 'package:ativi_dados/menu.dart';
import 'package:flutter/material.dart';

class Jogo extends StatelessWidget {
  final String chave;
  const Jogo({super.key, required this.chave});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Segunda Tela')),
      body: Center(
        child: Column(
          children: [
            Text("Funciona!"),
            SizedBox(height: 10),
            _RollSimulationExample(),
          ],
        ),
      ),
    );
  }
}

// Rotação dos dados e enumeração de imagem

class _RollSimulationExample extends StatefulWidget {
  const _RollSimulationExample();

  @override
  State<_RollSimulationExample> createState() => _RollSimulationExampleState();
}

class _RollSimulationExampleState extends State<_RollSimulationExample> {
  final _rng = Random();
  double _turns = 0.0;
  bool _rolling = false;
  Timer? _timer;

  // Para mostrar troca de faces (como dado real). Começa em 1.
  int _face = 1;
  int _face2 = 1;

  // Constrói caminho do asset (dado01..dado06). Fallback para ícone.
  String _assetPath(int face) =>
      'assets/images/dado${face.toString().padLeft(2, '0')}.png';

  Widget _diceImage({double size = 120}) {
    return Image.asset(
      _assetPath(_face),
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Icon(Icons.casino, size: size),
    );
  }

  Widget _diceImage2({double size = 120}) {
    return Image.asset(
      _assetPath(_face2),
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Icon(Icons.casino, size: size),
    );
  }

  void _roll() {
    if (_rolling) return;

    setState(() => _rolling = true);

    const ticks = 14; // quantidade de passos da “rolagem”
    const interval = Duration(milliseconds: 60);
    int tick = 0;

    _timer?.cancel();
    _timer = Timer.periodic(interval, (t) {
      tick++;

      setState(() {
        // Pequenos giros sucessivos — ajuste a intensidade conforme desejar
        _turns += 0.35;

        // Troca a face (1..6) para simular que o dado está girando
        _face = _rng.nextInt(6) + 1;
        _face2 = _rng.nextInt(6) + 1;
      });

      if (tick >= ticks) {
        // Valor final ao parar
        setState(() {
          _face = _rng.nextInt(6) + 1;
          _face2 = _rng.nextInt(6) + 1;
          _rolling = false;
          _turns = 0;
        });
        t.cancel();
      }
    });
  }

  void _resetDados() {
    setState(() {
      _face = 1;
      _face2 = 1;
      _turns = 0;
      _rolling = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          margin: const EdgeInsets.only(top: 12, bottom: 12),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            border: Border.all(color: Colors.black, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Resultado: ${_face + _face2}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 100),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          AnimatedRotation(
            turns: _turns,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            child: _diceImage(),
          ),
          AnimatedRotation(
            turns: _turns,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            child: _diceImage2(),
          ),
        ]),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _rolling ? null : _roll,
          icon: const Icon(Icons.casino),
          label: const Text('Rolar os dados'),
        ),
        ElevatedButton(
          onPressed: _resetDados,
          child: const Text('Resetar Dados'),
        ),
        ElevatedButton(
            onPressed: () {
              Navigator.pop(
                  context, MaterialPageRoute(builder: (context) => Menu()));
            },
            child: Text('Voltar para o menu'))
      ],
    );
  }
}
