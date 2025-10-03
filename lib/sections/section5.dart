import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Section5Screen extends StatelessWidget {
  const Section5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = <_Task>[
      _Task('5.1 Prop drilling ➝ Provider (interactive)', (_) => _PropDrillingDemo()),
      _Task('5.2 Shopping Cart (Provider demo)', (_) => _CartPage()),
      _Task('5.3 Async Loading Example (stub)', (_) => _AsyncDemoPage()),
      _Task('5.4 Settings Model (stub)', (_) => _SettingsPage()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Section 5 – Optional / Refactoring')),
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

/// ===================================================================
/// 5.1 INTERACTIVE DEMO: Prop Drilling vs Provider (two tabs)
/// ===================================================================

class _PropDrillingDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('5.1 Prop Drilling vs Provider'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.arrow_downward), text: 'Prop Drilling'),
              Tab(icon: Icon(Icons.hub), text: 'Provider'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _PDParent(),      // Prop Drilling example
            _PVParent(),      // Provider example
          ],
        ),
      ),
    );
  }
}

/* ------------------ PROP DRILLING VARIANT ------------------ */
// Parent holds state and passes value + callback down 3 levels.

class _PDParent extends StatefulWidget {
  const _PDParent();

  @override
  State<_PDParent> createState() => _PDParentState();
}

class _PDParentState extends State<_PDParent> {
  int _count = 0;
  void _increment() => setState(() => _count++);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        margin: const EdgeInsets.all(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: _PDChildA(
            count: _count,
            onIncrement: _increment,
          ),
        ),
      ),
    );
  }
}

class _PDChildA extends StatelessWidget {
  final int count;
  final VoidCallback onIncrement;
  const _PDChildA({required this.count, required this.onIncrement});

  @override
  Widget build(BuildContext context) {
    return _PDChildB(count: count, onIncrement: onIncrement);
  }
}

class _PDChildB extends StatelessWidget {
  final int count;
  final VoidCallback onIncrement;
  const _PDChildB({required this.count, required this.onIncrement});

  @override
  Widget build(BuildContext context) {
    return _PDLeaf(count: count, onIncrement: onIncrement);
  }
}

class _PDLeaf extends StatelessWidget {
  final int count;
  final VoidCallback onIncrement;
  const _PDLeaf({required this.count, required this.onIncrement});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Prop Drilling (passed through A → B → Leaf)'),
        const SizedBox(height: 12),
        Text('Count: $count', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: onIncrement,
          icon: const Icon(Icons.add),
          label: const Text('Increment'),
        ),
      ],
    );
  }
}

/* -------------------- PROVIDER VARIANT -------------------- */
// Model lives in Provider; deep child reads it without manual props.

class P5CounterModel extends ChangeNotifier {
  int _value = 0;
  int get value => _value;
  void inc() {
    _value++;
    notifyListeners();
  }
}

class _PVParent extends StatelessWidget {
  const _PVParent();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => P5CounterModel(),
      child: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: const Padding(
            padding: EdgeInsets.all(16),
            child: _PVChildA(),
          ),
        ),
      ),
    );
  }
}

class _PVChildA extends StatelessWidget {
  const _PVChildA();
  @override
  Widget build(BuildContext context) => const _PVChildB();
}

class _PVChildB extends StatelessWidget {
  const _PVChildB();
  @override
  Widget build(BuildContext context) => const _PVLeaf();
}

class _PVLeaf extends StatelessWidget {
  const _PVLeaf();

  @override
  Widget build(BuildContext context) {
    final count = context.watch<P5CounterModel>().value;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Provider (no prop drilling to Leaf)'),
        const SizedBox(height: 12),
        Text('Count: $count', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: () => context.read<P5CounterModel>().inc(),
          icon: const Icon(Icons.add),
          label: const Text('Increment'),
        ),
      ],
    );
  }
}

/// ===================================================================
/// 5.2 Shopping Cart (Provider demo) — working
/// ===================================================================

class CartItem {
  final String name;
  final double price;
  const CartItem(this.name, this.price);
}

class CartModel extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);

  double get total => _items.fold(0.0, (sum, i) => sum + i.price);

  void add(CartItem item) {
    _items.add(item);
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

class _CartPage extends StatelessWidget {
  final List<CartItem> _catalog = const [
    CartItem('Burger', 5.99),
    CartItem('Fries', 2.49),
    CartItem('Cola', 1.49),
    CartItem('Pizza Slice', 3.99),
    CartItem('Salad', 4.29),
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Shopping Cart (Provider)')),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 700;
            final catalog = _CatalogList(products: _catalog);
            final cart = _CartSummary();
            return isWide
                ? Row(
                    children: [
                      Expanded(child: catalog),
                      const VerticalDivider(width: 1),
                      Expanded(child: cart),
                    ],
                  )
                : Column(
                    children: [
                      Expanded(child: catalog),
                      const Divider(height: 1),
                      SizedBox(height: constraints.maxHeight * 0.45, child: cart),
                    ],
                  );
          },
        ),
      ),
    );
  }
}

class _CatalogList extends StatelessWidget {
  final List<CartItem> products;
  const _CatalogList({required this.products});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: products.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) {
        final p = products[i];
        return ListTile(
          leading: const Icon(Icons.fastfood),
          title: Text(p.name),
          subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
          trailing: ElevatedButton(
            onPressed: () => context.read<CartModel>().add(p),
            child: const Text('Add'),
          ),
        );
      },
    );
  }
}

class _CartSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Your Cart', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Expanded(
            child: cart.items.isEmpty
                ? const Center(child: Text('Cart is empty'))
                : ListView.separated(
                    itemCount: cart.items.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final item = cart.items[i];
                      return ListTile(
                        title: Text(item.name),
                        subtitle: Text('\$${item.price.toStringAsFixed(2)}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => context.read<CartModel>().removeAt(i),
                        ),
                      );
                    },
                  ),
          ),
          const SizedBox(height: 8),
          Text(
            'Total: \$${cart.total.toStringAsFixed(2)}',
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: cart.items.isEmpty ? null : () => context.read<CartModel>().clear(),
                child: const Text('Clear all'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: cart.items.isEmpty ? null : () {},
                child: const Text('Checkout'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ===================================================================
/// 5.3 Async Loading Example (stub)
/// ===================================================================

class _AsyncDemoPage extends StatelessWidget {
  Future<String> _fakeFetch() async {
    await Future.delayed(const Duration(seconds: 2));
    return 'Loaded data from fake API!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Async Loading (Stub)')),
      body: Center(
        child: FutureBuilder<String>(
          future: _fakeFetch(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              return Text(snapshot.data ?? '');
            }
          },
        ),
      ),
    );
  }
}

/// ===================================================================
/// 5.4 Settings Model (stub)
/// ===================================================================

class _SettingsPage extends StatefulWidget {
  @override
  State<_SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<_SettingsPage> {
  bool _notifications = true;
  double _volume = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings (Stub)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Enable notifications'),
              value: _notifications,
              onChanged: (v) => setState(() => _notifications = v),
            ),
            const SizedBox(height: 12),
            Text('Volume: ${(_volume * 100).round()}%'),
            Slider(
              value: _volume,
              onChanged: (v) => setState(() => _volume = v),
            ),
          ],
        ),
      ),
    );
  }
}
