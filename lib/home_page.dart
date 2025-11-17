import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:primeiro_app/models/tarefa_model.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.subtitulo});
  final String title;
  final String subtitulo;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Tarefa> tarefas = [];
  bool isLoading = true;
  late TextEditingController controllerTitulo;
  late TextEditingController controllerDescricao;

  @override
  void initState() {
    controllerDescricao = TextEditingController();
    controllerTitulo = TextEditingController();

    _getTarefas();
    
    super.initState();
  }

  Future<void> _getTarefas() async
  {
    setState(() {
      isLoading = true;
    });
    
    var dio = Dio();
    var response = await dio.get('/tarefa');
    var listaData = response.data as List;
    for(var data in listaData)
    {
      var tarefa = Tarefa(descricao: data['descricao'], titulo: data['titulo']);

        tarefas.add(tarefa);
    }
    setState((){});
  }
  @override
  void dispose() {
    controllerDescricao.dispose();
    controllerTitulo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 109, 201, 244),
        title: Text(widget.title),
      ),
      body:
      
       Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: controllerTitulo,
              //
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Digite um título para a tarefa"
              ),
            ),
          ),
           Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: controllerDescricao,
              //
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Digite uma descrição à tarefa"
              ),
            ),
          ),
          Expanded(
          child: ListView.builder(
          itemCount: tarefas.length,
          itemBuilder: (context, index)
          {
            return ListTile(
            leading: Icon(Icons.task),
            title: Text(tarefas[index].titulo),
            subtitle: Text(tarefas[index].descricao),
            trailing: Icon(Icons.arrow_right_alt_outlined),
            );
            
          }
      ),
          ),
        ]
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarTarefa,
        child: Icon(Icons.add),
          ));
  }
  void _adicionarTarefa() {
    var titulotarefa = controllerTitulo.text;
    var descricaotarefa = controllerDescricao.text;
    if (titulotarefa.trim().isEmpty) 
      {
      ScaffoldMessenger.of(context).showSnackBar
      (
        SnackBar(content: Text("Digite um título"))
      );
      return;
      }
          if (descricaotarefa.trim().isEmpty) 
      {
      ScaffoldMessenger.of(context).showSnackBar
      (
        SnackBar(content: Text("Digite uma tarefa válida"))
      );
      return;
      } 
      var tarefa = Tarefa(descricao: descricaotarefa, titulo : titulotarefa);     
    setState(()
            {
      tarefas.add(tarefa);
            });
            controllerDescricao.clear();
            controllerTitulo.clear();
            
    }
  }
