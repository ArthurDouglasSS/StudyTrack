import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const StudyTrack());
}

class StudyTrack extends StatelessWidget {
  const StudyTrack({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StudyTrack',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: const ColorScheme.dark(
          primary: Colors.deepPurple,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class Nota {
  String materia;
  double valor;
  double nota;

  Nota({
    required this.materia,
    required this.valor,
    required this.nota,
  });

  double get notaFinal => (nota / valor) * 10;
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int paginaAtual = 0;

  final List<String> tarefas = [];

  final Map<String, List<String>> horarios = {
    'Segunda': [],
    'Terça': [],
    'Quarta': [],
    'Quinta': [],
    'Sexta': [],
  };

  final List<Nota> notas = [];

  Timer? timer;
  DateTime agora = DateTime.now();

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        setState(() {
          agora = DateTime.now();
        });
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String saudacao() {
    int hora = agora.hour;

    if (hora < 12) {
      return "Bom Dia";
    } else if (hora < 18) {
      return "Boa Tarde";
    } else {
      return "Boa Noite";
    }
  }

  void adicionarTarefa() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Nova Tarefa"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Digite a tarefa",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() {
                  tarefas.add(controller.text);
                });
              }

              Navigator.pop(context);
            },
            child: const Text("Adicionar"),
          ),
        ],
      ),
    );
  }

  void adicionarHorario() {
    String diaSelecionado = 'Segunda';

    TextEditingController materiaController = TextEditingController();
    TextEditingController horaController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setModalState) {
          return AlertDialog(
            title: const Text("Novo Horário"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButton<String>(
                    value: diaSelecionado,
                    isExpanded: true,
                    items: horarios.keys.map((dia) {
                      return DropdownMenuItem(
                        value: dia,
                        child: Text(dia),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setModalState(() {
                        diaSelecionado = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: materiaController,
                    decoration: const InputDecoration(
                      labelText: "Matéria",
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: horaController,
                    decoration: const InputDecoration(
                      labelText: "Horário",
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancelar"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (materiaController.text.isNotEmpty &&
                      horaController.text.isNotEmpty) {
                    setState(() {
                      horarios[diaSelecionado]!.add(
                        "${materiaController.text} - ${horaController.text}",
                      );
                    });
                  }

                  Navigator.pop(context);
                },
                child: const Text("Adicionar"),
              ),
            ],
          );
        },
      ),
    );
  }

  void adicionarNota() {
    TextEditingController materiaController = TextEditingController();
    TextEditingController valorController = TextEditingController();
    TextEditingController notaController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Adicionar Nota"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: materiaController,
                decoration: const InputDecoration(
                  labelText: "Matéria",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: valorController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Quanto vale",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: notaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Sua nota",
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              if (materiaController.text.isNotEmpty &&
                  valorController.text.isNotEmpty &&
                  notaController.text.isNotEmpty) {
                setState(() {
                  notas.add(
                    Nota(
                      materia: materiaController.text,
                      valor: double.parse(valorController.text),
                      nota: double.parse(notaController.text),
                    ),
                  );
                });
              }

              Navigator.pop(context);
            },
            child: const Text("Salvar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final paginas = [
      TarefasPage(
        tarefas: tarefas,
        onAdd: adicionarTarefa,
        saudacao: saudacao(),
        agora: agora,
      ),

      HorariosPage(
        horarios: horarios,
        onAdd: adicionarHorario,
      ),

      NotasPage(
        notas: notas,
        onAdd: adicionarNota,
      ),
    ];

    return Scaffold(
      body: paginas[paginaAtual],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: paginaAtual,
        onTap: (index) {
          setState(() {
            paginaAtual = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.task_alt),
            label: "Tarefas",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: "Horários",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Notas",
          ),
        ],
      ),
    );
  }
}

class TarefasPage extends StatelessWidget {
  final List<String> tarefas;
  final VoidCallback onAdd;
  final String saudacao;
  final DateTime agora;

  const TarefasPage({
    super.key,
    required this.tarefas,
    required this.onAdd,
    required this.saudacao,
    required this.agora,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("StudyTrack"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              saudacao,
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "${agora.day}/${agora.month}/${agora.year}",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),

            Text(
              "${agora.hour.toString().padLeft(2, '0')}:${agora.minute.toString().padLeft(2, '0')}:${agora.second.toString().padLeft(2, '0')}",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Tarefas",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: tarefas.isEmpty
                  ? const Center(
                      child: Text(
                        "Nenhuma tarefa adicionada",
                        style: TextStyle(
                          color: Colors.white54,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: tarefas.length,
                      itemBuilder: (_, index) {
                        return Card(
                          elevation: 5,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.task_alt),
                            title: Text(tarefas[index]),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: onAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class HorariosPage extends StatelessWidget {
  final Map<String, List<String>> horarios;
  final VoidCallback onAdd;

  const HorariosPage({
    super.key,
    required this.horarios,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Horários"),
        centerTitle: true,
      ),

      body: ListView(
        children: horarios.entries.map((entry) {
          return Card(
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ExpansionTile(
              leading: const Icon(Icons.calendar_today),
              title: Text(
                entry.key,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              children: entry.value.isEmpty
                  ? [
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text("Nenhum horário"),
                      )
                    ]
                  : entry.value.map((horario) {
                      return ListTile(
                        leading: const Icon(Icons.access_time),
                        title: Text(horario),
                      );
                    }).toList(),
            ),
          );
        }).toList(),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: onAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class NotasPage extends StatelessWidget {
  final List<Nota> notas;
  final VoidCallback onAdd;

  const NotasPage({
    super.key,
    required this.notas,
    required this.onAdd,
  });

  double mediaGeral() {
    if (notas.isEmpty) return 0;

    double soma = 0;

    for (var nota in notas) {
      soma += nota.notaFinal;
    }

    return soma / notas.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notas"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [
                  Colors.deepPurple,
                  Colors.purple,
                ],
              ),
            ),
            child: Column(
              children: [
                const Text(
                  "Média Geral",
                  style: TextStyle(
                    fontSize: 20,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  mediaGeral().toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: notas.isEmpty
                ? const Center(
                    child: Text(
                      "Nenhuma nota adicionada",
                      style: TextStyle(
                        color: Colors.white54,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: notas.length,
                    itemBuilder: (_, index) {
                      final nota = notas[index];

                      return Card(
                        elevation: 5,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.grade),
                          title: Text(nota.materia),
                          subtitle: Text(
                            "Nota: ${nota.nota}/${nota.valor}",
                          ),
                          trailing: Text(
                            nota.notaFinal.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: onAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}