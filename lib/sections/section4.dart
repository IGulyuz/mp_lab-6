import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Section4Screen extends StatelessWidget {
  const Section4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = <_Task>[
      _Task('4.1 Counter (Provider: inc/dec/reset)', (_) => const _CounterProviderPage()),
      _Task('4.2 User Model (change username)', (_) => const _UserProviderPage()),
      _Task('4.3 Theme Switcher (local subtree)', (_) => const _ThemeProviderPage()),
      _Task('4.4 Todo List (add/remove)', (_) => const _TodoProviderPage()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Section 4 – Provider')),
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

// 4.1 CounterModel

class CounterModel extends ChangeNotifier {
  int _value = 0;
  int get value => _value;

  void increment() {
    _value++;
    notifyListeners();
  }

  void decrement() {
    _value--;
    notifyListeners();
  }

  void reset() {
    _value = 0;
    notifyListeners();
  }
}

class _CounterProviderPage extends StatelessWidget {
  const _CounterProviderPage();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Counter (Provider)')),
        body: Center(
          child: Consumer<CounterModel>(
            builder: (_, model, __) => Text(
              'Count: ${model.value}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
        floatingActionButton: Consumer<CounterModel>(
          builder: (_, model, __) => Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(onPressed: model.decrement, child: const Icon(Icons.remove)),
              const SizedBox(width: 12),
              FloatingActionButton(onPressed: model.increment, child: const Icon(Icons.add)),
              const SizedBox(width: 12),
              FloatingActionButton(onPressed: model.reset, child: const Icon(Icons.refresh)),
            ],
          ),
        ),
      ),
    );
  }
}

// 4.2 UserModel 

class UserModel extends ChangeNotifier {
  String _username = 'Guest';
  String get username => _username;

  void setUsername(String name) {
    _username = name.trim().isEmpty ? 'Guest' : name.trim();
    notifyListeners();
  }
}

class _UserProviderPage extends StatelessWidget {
  const _UserProviderPage();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('User Model')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Consumer<UserModel>(
                builder: (_, user, __) => Text(
                  'Current user: ${user.username}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const SizedBox(height: 12),
              _UserEditor(),
            ],
          ),
        ),
      ),
    );
  }
}

class _UserEditor extends StatefulWidget {
  @override
  State<_UserEditor> createState() => _UserEditorState();
}

class _UserEditorState extends State<_UserEditor> {
  final _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Enter new username'),
          onSubmitted: (val) => context.read<UserModel>().setUsername(val),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => context.read<UserModel>().setUsername(_controller.text),
          child: const Text('Update'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => context.read<UserModel>().setUsername('Admin'),
          child: const Text('Set to "Admin"'),
        ),
        const SizedBox(height: 12),
        Text('Preview: ${user.username}'),
      ],
    );
  }
}

// 4.3 ThemeModel 

class ThemeModel extends ChangeNotifier {
  bool _dark = false;
  bool get isDark => _dark;
  void toggle() {
    _dark = !_dark;
    notifyListeners();
  }
}

class _ThemeProviderPage extends StatelessWidget {
  const _ThemeProviderPage();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeModel(),
      child: Consumer<ThemeModel>(
        builder: (_, theme, __) {
          final data = theme.isDark
              ? ThemeData.dark(useMaterial3: true)
              : ThemeData.light(useMaterial3: true);
          return Theme(
            data: data.copyWith(colorScheme: data.colorScheme.copyWith(primary: Colors.teal)),
            child: Scaffold(
              appBar: AppBar(title: const Text('Theme Switcher (Local)')),
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Current: ${theme.isDark ? "Dark" : "Light"}'),
                    const SizedBox(height: 12),
                    Switch(
                      value: theme.isDark,
                      onChanged: (_) => theme.toggle(),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Sample Button'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// 4.4 TodoListModel 

class TodoListModel extends ChangeNotifier {
  final List<String> _items = [];
  List<String> get items => List.unmodifiable(_items);

  void add(String text) {
    final t = text.trim();
    if (t.isEmpty) return;
    _items.add(t);
    notifyListeners();
  }

  void removeAt(int index) {
    if (index < 0 || index >= _items.length) return;
    _items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

class _TodoProviderPage extends StatelessWidget {
  const _TodoProviderPage();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TodoListModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Todo List (Provider)')),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: _TodoBody(),
        ),
      ),
    );
  }
}

class _TodoBody extends StatefulWidget {
  const _TodoBody();

  @override
  State<_TodoBody> createState() => _TodoBodyState();
}

class _TodoBodyState extends State<_TodoBody> {
  final _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add() {
    context.read<TodoListModel>().add(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoListModel>().items;
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(hintText: 'New todo'),
                onSubmitted: (_) => _add(),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _add, child: const Text('Add')),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.separated(
            itemCount: todos.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) => ListTile(
              title: Text(todos[i]),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => context.read<TodoListModel>().removeAt(i),
              ),
            ),
          ),
        ),
        if (todos.isNotEmpty)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => context.read<TodoListModel>().clear(),
              child: const Text('Clear all'),
            ),
          ),
      ],
    );
  }
}
