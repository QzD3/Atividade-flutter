import 'package:ativi_dados/jogo.dart';
import 'package:flutter/material.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Menu')),
        body: Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: 300,
                // height opcional, deixa o container se ajustar
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 83, 216, 112),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(4, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize:
                        MainAxisSize.min, // <--- evita que o container cresça
                    children: [
                      const SizedBox(
                          height: 100), // espaço para a imagem flutuante
                      Text(
                        'Seja bem vindo ao jogo do bicho',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w700),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Toque em rolar dados para que os dados rolem na sua tela, garantindo um resultado aleatório, o resto você se vira',
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 50),
                      ElevatedButton(
                        child: Text('Ir para o Jogo'),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Jogo(chave: 'passkey')),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // Imagem flutuante
              Positioned(
                top: -50,
                left: 75, // centraliza horizontalmente (300 - 150)/2
                child: Image.asset(
                  'assets/images/dado02.png',
                  width: 150,
                  height: 150,
                ),
              ),
            ],
          ),
        ));
  }
}
