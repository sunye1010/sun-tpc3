import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registo TPC3',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const RegistoPage(),
    );
  }
}

class RegistoPage extends StatefulWidget {
  const RegistoPage({super.key});

  @override
  State<RegistoPage> createState() => _RegistoPageState();
}

class _RegistoPageState extends State<RegistoPage> {
  String? _perfil; // variável que guarda a escolha

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registo de Utilizadora'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Selecione o seu perfil:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          // Opção 1
          RadioListTile<String>(
            title: const Text('Estudante Secundário'),
            value: 'Secundário',
            groupValue: _perfil,
            onChanged: (v) => setState(() => _perfil = v),
          ),
          
          // Opção 2 
          RadioListTile<String>(
            title: const Text('Estudante Universitária'),
            value: 'Universitária',
            groupValue: _perfil,
            onChanged: (v) => setState(() => _perfil = v),
          ),
          
          // Opção 3
          RadioListTile<String>(
            title: const Text('Alumna'),
            value: 'Alumna',
            groupValue: _perfil,
            onChanged: (v) => setState(() => _perfil = v),
          ),
          
          const SizedBox(height: 30),
          
          // Botão de Confirmação
          ElevatedButton(
            onPressed: () {
              if (_perfil != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Sucesso: Perfil $_perfil selecionado'),
                    backgroundColor: Colors.green,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Por favor, selecione um perfil')),
                );
              }
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }
}