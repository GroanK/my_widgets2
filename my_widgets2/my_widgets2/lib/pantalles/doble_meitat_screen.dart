import 'package:flutter/material.dart';

class DobleMeitatScreen extends StatefulWidget {
  @override
  State<DobleMeitatScreen> createState() {
    return _DobleMeitatScreenState();
  }
}

class _DobleMeitatScreenState extends State<DobleMeitatScreen> {
  double valorActual = 1;

  void onMeitat() {
    valorActual = valorActual / 2;
    setState(() {});
  }

  void onInit() {
    valorActual = 1;
    setState(() {});
  }

  void onDoble() {
    valorActual = valorActual * 2;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Doble y Mitad para Raul Lorman'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Pulsa el botón que quieras',
                style: TextStyle(fontSize: 30),
              ),
              Text(
                'Valor actual: $valorActual',
                style: const TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton(
              onPressed: onMeitat,
              tooltip: 'Mitad',
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              child: const Icon(Icons.swipe_down),
            ),
            const SizedBox(width: 15),
            FloatingActionButton(
              onPressed: onInit,
              tooltip: 'Inicializar',
              backgroundColor: Colors.yellowAccent,
              foregroundColor: Colors.black,
              child: const Icon(Icons.circle_outlined),
            ),
            const SizedBox(width: 15),
            FloatingActionButton(
              onPressed: onDoble,
              tooltip: 'Doble',
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              child: const Icon(Icons.swipe_up),
            ),
          ],
        ),
      ),
    );
  }
}
