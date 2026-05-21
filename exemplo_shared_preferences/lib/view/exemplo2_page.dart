import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class Exemplo2Page extends StatefulWidget {
  const Exemplo2Page({super.key});

  @override
  State<Exemplo2Page> createState() => _Exemplo2PageState();
}

class _Exemplo2PageState extends State<Exemplo2Page> {
  // Escopo 'late' permite criar uma variável/obj inicialmente nula, sendo possível mudar o valor dela depois [pode ser mudada quantas vezes necessárias]
  late SharedPreferences _prefs; // Cria ele inicialmente NULL 
  // SharedPreferences? _prefs; // torna a variável em NULL
  bool _darkMode = false;

  // Métodos de conexão com o SharedPreferences
  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  // Método para buscar dados no shared
  void _loadPreferences() async{
    _prefs = await
    SharedPreferences.getInstance(); // Pega as informações salvas do Shared
    setState(() {
      _darkMode = _prefs.getBool("darkMode") ?? false;
      // Verificação de nullidade obrigatória: '??' se caso for a chave darkMode no Shared seja nula [não tenha valor etribuido ainda] a variavel _darkMode será 'false'
    });
  }

  // Método para salvar dados no Shared
  void _savePreferences() async{
    setState(() {
      _darkMode = !_darkMode;
    });
    await _prefs.setBool("darkMode", _darkMode); // Atribuindo o valor da variável _darkMode à chave darkmode do Shared
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Modo escuro com Shared Preferences"),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Tema Atual: ${_darkMode ? "Escuro" : "Claro"}"),
            Switch(
              value: _darkMode,
              onChanged: (_)=> _savePreferences() ) // Switch
          ],
        ),
      ),
    );
  }
}