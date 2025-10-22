import 'package:flutter/material.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  String _response = '';
  TextEditingController? _ctrlCep = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Digite um CEP'),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              controller: _ctrlCep,
              keyboardType: TextInputType.number,
              style: TextStyle(fontStyle: FontStyle.italic),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "########",
              ),
            ),
          ),
          ElevatedButton(
              onPressed: () {
                var cep = _ctrlCep!.text;
                buscaCep(cep);
              }, child: Text("Consultar")),
          SizedBox(height: 20),
          Text('$_response'),
        ],
      ),
    );
  }


  Future<void> buscaCep(String cep) async {
    final url = Uri.parse('https://viacep.com.br/ws/$cep/json/');
    try {
      print(url);
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _response = data.toString();
          //parse json
        });
      } else {
        setState(() {
          _response = 'Erro: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _response = 'Erro: $e';
      });
    }
  }

}
