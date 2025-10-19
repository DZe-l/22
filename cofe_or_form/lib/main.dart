import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Объединённое приложение',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Меню')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MessageScreen()),
                );
              },
              child: const Text('Форма сообщения'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CoffeeScreen()),
                );
              },
              child: const Text('Заказ кофе'),
            ),
          ],
        ),
      ),
    );
  }
}

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final TextEditingController _toController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _toController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final to = _toController.text;
    final message = _messageController.text;
    if (to.isNotEmpty && message.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Сообщение отправлено $to: $message')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Заполните поля')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Форма сообщения')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _toController,
              decoration: const InputDecoration(labelText: 'Кому', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _messageController,
              decoration: const InputDecoration(labelText: 'Сообщение', border: OutlineInputBorder()),
              maxLines: 3,
            ),
            const SizedBox(height: 24.0),
            ElevatedButton(
              onPressed: _sendMessage,
              child: const Text('Отправить'),
            ),
          ],
        ),
      ),
    );
  }
}

class CoffeeScreen extends StatefulWidget {
  const CoffeeScreen({super.key});

  @override
  State<CoffeeScreen> createState() => _CoffeeScreenState();
}

class _CoffeeScreenState extends State<CoffeeScreen> {
  bool isHot = true;
  List<String> additives = [];
  String delivery = 'Самовывоз';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Заказ кофе')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ToggleButtons(
                  isSelected: [isHot, !isHot],
                  onPressed: (index) {
                    setState(() {
                      isHot = index == 0;
                    });
                  },
                  children: const [
                    Padding(padding: EdgeInsets.all(8.0), child: Text('Горячий')),
                    Padding(padding: EdgeInsets.all(8.0), child: Text('Холодный')),
                  ],
                ),
                const SizedBox(width: 16.0),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isHot ? Colors.red : Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24.0),
            const Text('Добавки:'),
            CheckboxListTile(
              title: const Text('Молоко'),
              value: additives.contains('Молоком'),
              onChanged: (selected) {
                setState(() {
                  if (selected == true) additives.add('Молоком');
                  else additives.remove('Молоком');
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Сливки'),
              value: additives.contains('Сливками'),
              onChanged: (selected) {
                setState(() {
                  if (selected == true) additives.add('Сливками');
                  else additives.remove('Сливками');
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Сахар'),
              value: additives.contains('Сахаром'),
              onChanged: (selected) {
                setState(() {
                  if (selected == true) additives.add('Сахаром');
                  else additives.remove('Сахаром');
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Сироп'),
              value: additives.contains('Сиропом'),
              onChanged: (selected) {
                setState(() {
                  if (selected == true) additives.add('Сиропом');
                  else additives.remove('Сиропом');
                });
              },
            ),
            const SizedBox(height: 24.0),
            const Text('Способ доставки:'),
            DropdownButton<String>(
              value: delivery,
              onChanged: (newValue) {
                setState(() {
                  delivery = newValue!;
                });
              },
              items: const [
                DropdownMenuItem(value: 'Самовывоз', child: Text('Самовывоз')),
                DropdownMenuItem(value: 'Доставка', child: Text('Доставка')),
              ],
            ),
            const SizedBox(height: 32.0),
            ElevatedButton.icon(
              icon: const Icon(Icons.delivery_dining),
              label: const Text('Доставить'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Фамилия: Заноздра')),
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SummaryScreen(isHot: isHot, additives: additives, delivery: delivery)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class SummaryScreen extends StatelessWidget {
  final bool isHot;
  final List<String> additives;
  final String delivery;

  const SummaryScreen({super.key, required this.isHot, required this.additives, required this.delivery});

  @override
  Widget build(BuildContext context) {
    String temp = isHot ? 'Горячий' : 'Холодный';
    String adds = additives.isEmpty ? 'без добавок' : 'с ${additives.join(', ')}';
    return Scaffold(
      appBar: AppBar(title: const Text('Описание заказа')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$temp кофе $adds,',
                style: const TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),Text(
                'доставка: $delivery',
                style: const TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
    );
  }
}