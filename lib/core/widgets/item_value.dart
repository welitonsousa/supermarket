import 'package:flutter/material.dart';

class ItemValue extends StatelessWidget {
  final String label;
  final TextAlign? textAlign;
  const ItemValue({
    super.key,
    required this.label,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Text(
      label,
      textAlign: textAlign,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    ));
  }
}
