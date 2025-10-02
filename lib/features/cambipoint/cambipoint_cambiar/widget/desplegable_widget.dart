import 'package:flutter/material.dart';

class DesplegableWidget extends StatefulWidget {
  final Widget content;
  final Widget Function(bool isExpanded) title;

  const DesplegableWidget({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  State<DesplegableWidget> createState() => _DesplegableWidgetState();
}

class _DesplegableWidgetState extends State<DesplegableWidget> {
  bool _isExpanded = true;

  void toggleDesplegable() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: toggleDesplegable,
            child: widget.title(_isExpanded),
          ),
        ),
        if (_isExpanded) widget.content
      ],
    );
  }
}
