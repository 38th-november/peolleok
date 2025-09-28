import 'package:flutter/material.dart';

class BouncyIconButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget icon;
  final double scaleDown;
  final Duration duration;
  final EdgeInsets padding;

  const BouncyIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.scaleDown = 0.9,
    this.duration = const Duration(milliseconds: 100),
    this.padding = const EdgeInsets.all(8),
  });

  @override
  State<BouncyIconButton> createState() => _BouncyIconButtonState();
}

class _BouncyIconButtonState extends State<BouncyIconButton> {
  double _scale = 1.0;
  bool _isHovered = false;

  void _handleTapDown(TapDownDetails _) {
    setState(() => _scale = widget.scaleDown);
  }

  void _handleTapUp(TapUpDetails _) {
    setState(() => _scale = 1.0);
    widget.onPressed();
  }

  void _handleTapCancel() {
    setState(() => _scale = 1.0);
  }

  void _handleHover(bool isHovering) {
    setState(() => _isHovered = isHovering);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _handleHover(true),
      onExit: (_) => _handleHover(false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        child: AnimatedScale(
          scale: _scale,
          duration: widget.duration,
          child: Padding(
            padding: widget.padding,
            child: AnimatedOpacity(
              opacity: _isHovered ? 0.9 : 1.0, // 호버 시 투명도 변화
              duration: const Duration(milliseconds: 100),
              child: widget.icon,
            ),
          ),
        ),
      ),
    );
  }
}
