import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: AnimatedCheckboxDemo()));
}

class AnimatedCheckboxDemo extends StatefulWidget {
  const AnimatedCheckboxDemo({super.key});

  @override
  State<AnimatedCheckboxDemo> createState() => _AnimatedCheckboxDemoState();
}

class _AnimatedCheckboxDemoState extends State<AnimatedCheckboxDemo> {
  final GlobalKey<AnimatedListState> _keyedListKey = GlobalKey();
  final List<String> _items = ["A", "B", "C"];

  void _insertAtStart() {
    setState(() {
    //   _items.insert(0, "X${DateTime.now()}");
    // _keyedListKey.currentState?.insertItem(0);

    _items.insert(_items.length - 2, "X${DateTime.now()}");
    // _keyedListKey.currentState?.insertItem(_items.length - 2);

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AnimatedList Reuse Demo")),
      body: Column(
        children: [
          const Text("With Key (state đúng)"),
          // Expanded(child: buildAnimatedList()),
          Expanded(child: buildCheckBoxList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _insertAtStart,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget buildCheckBoxList() {
    return ListView.builder(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        return CheckboxTile(_items[index], key: ValueKey(_items[index]));
      },
    );
  }

  AnimatedList buildAnimatedList() {
    return AnimatedList(
      key: _keyedListKey,
      initialItemCount: _items.length,
      itemBuilder: (context, index, animation) {
        return SizeTransition(
          sizeFactor: animation,
          child: CheckboxTile(_items[index], key: ValueKey(_items[index])),
        );
      },
    );
  }
}

class CheckboxTile extends StatefulWidget {
  final String label;

  const CheckboxTile(this.label, {super.key});

  @override
  State<CheckboxTile> createState() => _CheckboxTileState();
}

class _CheckboxTileState extends State<CheckboxTile> {
  bool isChecked = false;

  @override
  void initState() {
    print('🌿Init ${widget.label}');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print('🏁build ${widget.label}');
    return CheckboxListTile(
      title: Text(widget.label),
      value: isChecked,
      onChanged: (v) => setState(() => isChecked = v ?? false),
    );
  }
}
