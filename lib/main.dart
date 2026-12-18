import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: FutureExamplePage(),
    );
  }
}

class FutureExamplePage extends StatefulWidget {
  const FutureExamplePage({super.key});

  @override
  State<FutureExamplePage> createState() => _FutureExamplePageState();
}

class _FutureExamplePageState extends State<FutureExamplePage> {
  // 1. Переменная, которая хранит процесс загрузки
  late Future<String> _statusFuture;

  @override
  void initState() {
    super.initState();
    // 2. Запускаем задачу ОДИН раз при открытии экрана
    _statusFuture = _fetchData();
  }

  // 3. Функция с типом Future<String>
  Future<String> _fetchData() async {
    await Future.delayed(const Duration(seconds: 3));
    return 'даров.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Пример FutureBuilder')),
      body: Center(
        // 4. Виджет FutureBuilder следит за _statusFuture
        child: FutureBuilder<String>(
          future: _statusFuture,
          builder: (context, snapshot) {
            // Состояние 1: Идёт загрузка (первые 3 секунды)
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            // Состояние 2: Если случилась ошибка
            if (snapshot.hasError) {
              return Text('Ошибка: ${snapshot.error}');
            }
            // Состояние 3: Успешный return — показываем строку
            if (snapshot.hasData) {
              return Text(
                snapshot.data!,
                style: const TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              );
            }
            return const Text('Пусто');
          },
        ),
      ),
    );
  }
}
