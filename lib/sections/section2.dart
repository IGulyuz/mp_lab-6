import 'package:flutter/material.dart';

class Section2Screen extends StatelessWidget {
  const Section2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = <_Task>[
      _Task('2.1–2.2 Counter (+ / −)', (_) => const _CounterPage()),
      _Task('2.3 Toggle Visibility', (_) => const _VisibilityTogglePage()),
      _Task('2.4 Add Items to List', (_) => const _AddItemListPage()),
      _Task('2.5 Color Box', (_) => const _ColorBoxPage()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Section 2 – Utilizing setState')),
      body: ListView(
        children: tasks
            .map((t) => ListTile(
                  title: Text(t.title),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: t.builder),
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class _Task {
  final String title;
  final WidgetBuilder builder;
  const _Task(this.title, this.builder);
}

// Task 1 & 2: 
class _CounterPage extends StatefulWidget {
  const _CounterPage();

  @override
  State<_CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<_CounterPage> {
  int _counter = 0;

  void _inc() => setState(() => _counter++);
  void _dec() => setState(() => _counter--);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Center(
        child: Text('Count: $_counter',
            style: Theme.of(context).textTheme.headlineMedium),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: _dec, child: const Icon(Icons.remove)),
          const SizedBox(width: 12),
          FloatingActionButton(onPressed: _inc, child: const Icon(Icons.add)),
        ],
      ),
    );
  }
}

// Task 3: Toggle Visibility
class _VisibilityTogglePage extends StatefulWidget {
  const _VisibilityTogglePage();

  @override
  State<_VisibilityTogglePage> createState() => _VisibilityTogglePageState();
}

class _VisibilityTogglePageState extends State<_VisibilityTogglePage> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toggle Visibility')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_isVisible) const Text('Now you see me 👋'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => setState(() => _isVisible = !_isVisible),
              child: Text(_isVisible ? 'Hide' : 'Show'),
            ),
          ],
        ),
      ),
    );
  }
}

// Task 4: Add Items to List
class _AddItemListPage extends StatefulWidget {
  const _AddItemListPage();

  @override
  State<_AddItemListPage> createState() => _AddItemListPageState();
}

class _AddItemListPageState extends State<_AddItemListPage> {
  final _controller = TextEditingController();
  final List<String> _items = [];

  void _add() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _items.add(text);
      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Items')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(hintText: 'New item'),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: _add, child: const Text('Add')),
            ]),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (_, i) =>
                    ListTile(leading: const Icon(Icons.check), title: Text(_items[i])),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Task 5: Color Box
class _ColorBoxPage extends StatefulWidget {
  const _ColorBoxPage();

  @override
  State<_ColorBoxPage> createState() => _ColorBoxPageState();
}

class _ColorBoxPageState extends State<_ColorBoxPage> {
  Color _color = Colors.grey.shade300;

  void _set(Color c) => setState(() => _color = c);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Box')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Container(width: 200, height: 200, color: _color)),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            children: [
              ElevatedButton(onPressed: () => _set(Colors.red), child: const Text('Red')),
              ElevatedButton(onPressed: () => _set(Colors.green), child: const Text('Green')),
              ElevatedButton(onPressed: () => _set(Colors.blue), child: const Text('Blue')),
            ],
          ),
        ],
      ),
    );
  }
}
