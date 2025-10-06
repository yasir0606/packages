import 'package:flutter/material.dart';

class RatingBar extends StatefulWidget {
  final bool isHalfAllowed;
  final Color emptyColor;
  final Color filledColor;
  final IconData filledIcon;
  final IconData emptyIcon;
  final ValueChanged<double> onRatingChanged;
  final double initialRating;
  final int maxRating;
  final double size;
  final double spacing;

  const RatingBar({
    super.key,
    required this.isHalfAllowed,
    required this.emptyColor,
    required this.filledColor,
    required this.filledIcon,
    required this.emptyIcon,
    required this.onRatingChanged,
    this.initialRating = 0,
    this.maxRating = 5,
    this.size = 32,
    this.spacing = 4,
  });

  @override
  State<RatingBar> createState() => _RatingBarState();
}

class _RatingBarState extends State<RatingBar> {
  late double _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.initialRating;
  }

  void _updateRating(int index, TapDownDetails details, BuildContext context) {
    final renderBox = context.findRenderObject() as RenderBox;
    final localPos = renderBox.globalToLocal(details.globalPosition);

    double newRating;
    if (widget.isHalfAllowed) {
      if (localPos.dx <= widget.size / 2) {
        newRating = index + 0.5;
      } else {
        newRating = index + 1.0;
      }
    } else {
      newRating = index + 1.0;
    }

    setState(() => _rating = newRating);
    widget.onRatingChanged(newRating);
  }

  Widget _buildStar(int index) {
    final filled = index + 1 <= _rating;
    final halfFilled =
        widget.isHalfAllowed && (_rating - index > 0 && _rating - index < 1);

    Widget icon;
    if (filled) {
      icon = Icon(
        widget.filledIcon,
        color: widget.filledColor,
        size: widget.size,
      );
    } else if (halfFilled) {
      icon = Stack(
        alignment: Alignment.center,
        children: [
          Icon(widget.emptyIcon, color: widget.emptyColor, size: widget.size),
          ClipRect(
            clipper: _HalfClipper(),
            child: Icon(
              widget.filledIcon,
              color: widget.filledColor,
              size: widget.size,
            ),
          ),
        ],
      );
    } else {
      icon = Icon(
        widget.emptyIcon,
        color: widget.emptyColor,
        size: widget.size,
      );
    }

    return GestureDetector(
      onTapDown: (details) => _updateRating(index, details, context),
      child: Padding(
        padding: EdgeInsets.only(
          right: index == widget.maxRating - 1 ? 0 : widget.spacing,
        ),
        child: icon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.maxRating, (i) => _buildStar(i)),
    );
  }
}

class _HalfClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) => Rect.fromLTWH(0, 0, size.width / 2, size.height);

  @override
  bool shouldReclip(covariant CustomClipper oldClipper) => false;
}
