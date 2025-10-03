import 'package:flutter/material.dart';

class Section3Screen extends StatelessWidget {
  const Section3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = <_Task>[
      _Task('3.1 Parent manages child Switch', (_) => const _SwitchManagerPage()),
      _Task('3.2 Temperature Converter (parent owns state)', (_) => const _TempConverterPage()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Section 3 – Lifting State Up')),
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

// 3.1 Parent Child Switch

class _SwitchManagerPage extends StatefulWidget {
  const _SwitchManagerPage();

  @override
  State<_SwitchManagerPage> createState() => _SwitchManagerPageState();
}

class _SwitchManagerPageState extends State<_SwitchManagerPage> {
  bool _isActive = false; // parent owns the state

  void _onChanged(bool value) {
    setState(() => _isActive = value); // parent updates
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parent manages child Switch')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Switch is: ${_isActive ? "ON" : "OFF"}'),
            const SizedBox(height: 12),
            _ChildSwitch(
              value: _isActive,         // parent passes down value
              onChanged: _onChanged,    // parent passes callback
            ),
          ],
        ),
      ),
    );
  }
}

class _ChildSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const _ChildSwitch({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Switch(value: value, onChanged: onChanged);
  }
}

// 3.2 Temperature Converter

class _TempConverterPage extends StatefulWidget {
  const _TempConverterPage();

  @override
  State<_TempConverterPage> createState() => _TempConverterPageState();
}

class _TempConverterPageState extends State<_TempConverterPage> {
  double _celsius = 25; // parent state

  void _onCelsiusChanged(double newC) {
    setState(() => _celsius = newC.clamp(-100, 100));
  }

  double get _fahrenheit => _celsius * 9 / 5 + 32;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Temperature Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _CelsiusEditor(
              celsius: _celsius,
              onChanged: _onCelsiusChanged,
            ),
            const SizedBox(height: 16),
            Text('Fahrenheit: ${_fahrenheit.toStringAsFixed(1)} °F',
                style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}

class _CelsiusEditor extends StatelessWidget {
  final double celsius;
  final ValueChanged<double> onChanged;
  const _CelsiusEditor({required this.celsius, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Celsius: ${celsius.toStringAsFixed(1)} °C',
            style: Theme.of(context).textTheme.titleMedium),
        Slider(
          min: -50,
          max: 50,
          divisions: 100,
          value: celsius,
          label: '${celsius.toStringAsFixed(1)} °C',
          onChanged: onChanged, // child notifies parent
        ),
      ],
    );
  }
}
