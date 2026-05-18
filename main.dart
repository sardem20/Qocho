import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      builder: (context) => MeuApp(),
    ),
  );
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 102, 0, 255),
          secondary: const Color.fromARGB(255, 69, 72, 170),
        ),
      ),

      // Define qual tela será exibida primeiro.
      home: TeladDesign(),
    );
  }
}

class TeladDesign extends StatefulWidget {
  @override
  State<TeladDesign> createState() => _TeladDesignState();
}

class _TeladDesignState extends State<TeladDesign> {
  var perguntaSelecionada = 0;
  var statusResposta = "";

  final List<Map<String, dynamic>> perguntas = [
    {
      'pergunta': 'Qual Jedi é esse?',
      'imagem':
          'https://lumiere-a.akamaihd.net/v1/images/Mace-Windu_b35242e5.jpeg?region=0%2C0%2C1637%2C921',
      'respostas': ['Yoda', 'Mace-Windu', 'Obi-Wan'],
    },
    {
      'pergunta': 'Qual tipo de tropa é esse ?',
      'imagem':
          'data:image/jpeg;base64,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',
      'respostas': ['Scout-Trooper', 'Imperial-army', 'Guarda-Real'],
    },
    {
      'pergunta': 'Que tipo de arma é essa ?',
      'imagem':
          'https://static.wixstatic.com/media/e63946_2f590620fc6e425a91b2fbe64f7e45c0~mv2.webp/v1/fill/w_480,h_710,al_c,q_80,usm_0.66_1.00_0.01,enc_avif,quality_auto/e63946_2f590620fc6e425a91b2fbe64f7e45c0~mv2.webp',
      'respostas': ['E-10R', 'Sabre-jedi', 'DL-44 blaster carbine'],
    },
  ];

  void responder() {
    setState(() {
      perguntaSelecionada++;

      if (perguntaSelecionada >= perguntas.length) {
        perguntaSelecionada = 0;
      }
    });
    setState(() {
      statusResposta = 'Pergunta Respondida. Nova posição: $perguntaSelecionada';
    });
  }

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final perguntaAtual = perguntas[perguntaSelecionada];
    final List<String> respostas =
        List<String>.from(perguntaAtual['respostas']);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Perguntas',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 10,
          ),
        ),
        backgroundColor: cores.secondary,
        centerTitle: true,
      ),
      body: Column(
        children: [
          TextosPergunta(perguntaAtual['pergunta']),
          Text(statusResposta),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Image.network(
              perguntaAtual['imagem'],
              height: 150,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),
          BotaoResposta(respostas[0], responder),
          BotaoResposta(respostas[1], responder),
          BotaoResposta(respostas[2], responder),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

class BotaoResposta extends StatelessWidget {
  final String texto;
  final VoidCallback aoClicar;
  const BotaoResposta(this.texto, this.aoClicar, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 5,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {
          print('Resposta escolhida: $texto');

          aoClicar();
        },
        child: Text(texto),
      ),
    );
  }
}

class TextosPergunta extends StatelessWidget {
  final String texto;

  const TextosPergunta(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
