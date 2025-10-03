import 'package:flutter/material.dart';

class Section1Screen extends StatelessWidget {
  const Section1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = <_Task>[
      _Task('1.1 Static Profile Card', (_) => const _StaticProfileCard()),
      _Task('1.2 Interactive Profile Card', (_) => const _InteractiveProfileCard()),
      _Task('1.3 Product Card', (_) => const _ProductCardDemo()),
      _Task('1.4 Like Button (Static)', (_) => const _LikeButton(interactive: false)),
      _Task('1.5 Like Button (Interactive)', (_) => const _LikeButton(interactive: true)),
      _Task('1.6 Username Form', (_) => const _UserNameFormDemo()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Section 1 – Understanding State')),
      body: ListView(
        children: tasks
            .map((t) => ListTile(
                  title: Text(t.title),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context)
                      .push(MaterialPageRoute(builder: t.builder)),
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

class _StaticProfileCard extends StatelessWidget {
  const _StaticProfileCard();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Static Profile Card')),
      body: const Center(
        child: Card(
          child: ListTile(
            leading: Icon(Icons.person),
            title: Text('Gulyuz Ibragimova'),
            subtitle: Text('g.ibragimova@newuu.uz'),
          ),
        ),
      ),
    );
  }
}

class _InteractiveProfileCard extends StatefulWidget {
  const _InteractiveProfileCard();

  @override
  State<_InteractiveProfileCard> createState() => _InteractiveProfileCardState();
}

class _InteractiveProfileCardState extends State<_InteractiveProfileCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Interactive Profile Card')),
      body: const Center(
        child: Card(
          child: ListTile(
            leading: Icon(Icons.person),
            title: Text('Gulyuz Ibragimova'),
            subtitle: Text('g.ibragimova@newuu.uz'),
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String productName;
  final double price;
  const _ProductCard({required this.productName, required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.shopping_bag),
        title: Text(productName),
        subtitle: Text('\$${price.toStringAsFixed(2)}'),
      ),
    );
  }
}

class _ProductCardDemo extends StatelessWidget {
  const _ProductCardDemo();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Card Demo')),
      body: const Center(
        child: _ProductCard(productName: 'Wireless Mouse', price: 19.99),
      ),
    );
  }
}

class _LikeButton extends StatefulWidget {
  final bool interactive;
  const _LikeButton({required this.interactive});

  @override
  State<_LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<_LikeButton> {
  bool _isLiked = false;
  void _toggle() => setState(() => _isLiked = !_isLiked);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.interactive
              ? 'LikeButton (Interactive)'
              : 'LikeButton (Static)')),
      body: Center(
        child: IconButton(
          icon: Icon(
            _isLiked ? Icons.favorite : Icons.favorite_border,
            color: _isLiked ? Colors.pink : null,
            size: 64,
          ),
          onPressed: widget.interactive ? _toggle : null,
        ),
      ),
    );
  }
}

class _UserNameFormDemo extends StatefulWidget {
  const _UserNameFormDemo();

  @override
  State<_UserNameFormDemo> createState() => _UserNameFormDemoState();
}

class _UserNameFormDemoState extends State<_UserNameFormDemo> {
  String _userName = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Username Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Enter your name'),
              onChanged: (val) => setState(() => _userName = val),
            ),
            const SizedBox(height: 16),
            Text('Current: ${_userName.isEmpty ? "(empty)" : _userName}'),
          ],
        ),
      ),
    );
  }
}
