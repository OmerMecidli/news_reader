import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FontSizeBottomSheet extends StatefulWidget {
  final double initialFontSize;
  final ValueChanged<double> onChanged;

  const FontSizeBottomSheet({
    super.key,
    required this.initialFontSize,
    required this.onChanged,
  });

  @override
  State<FontSizeBottomSheet> createState() => _FontSizeBottomSheetState();
}

class _FontSizeBottomSheetState extends State<FontSizeBottomSheet> {
  late double _fontSize;

  @override
  void initState() {
    super.initState();
    _fontSize = widget.initialFontSize;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Font Size', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
            Slider(
              value: _fontSize,
              min: 12.0,
              max: 30.0,
              onChanged: (value) {
                setState(() => _fontSize = value);
                widget.onChanged(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}
