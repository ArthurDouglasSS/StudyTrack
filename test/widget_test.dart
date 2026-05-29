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
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int paginaAtual = 0;

  final paginas = [
    const TarefasPage(),
    const HorariosPage(),
    const NotasPage(),
  ];

  @override
  Widget build(BuildContext context) {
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
            icon: Icon(Icons.check),
            label: 'Tarefas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Horários',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Notas',
          ),
        ],
      ),
    );
  }
}

class TarefasPage extends StatelessWidget {
  const TarefasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tarefas'),
      ),
      body: const Center(
        child: Text(
          'Área de tarefas',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class HorariosPage extends StatelessWidget {
  const HorariosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Horários'),
      ),
      body: const Center(
        child: Text(
          'Área de horários',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class NotasPage extends StatelessWidget {
  const NotasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notas'),
      ),
      body: const Center(
        child: Text(
          'Área de notas',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}