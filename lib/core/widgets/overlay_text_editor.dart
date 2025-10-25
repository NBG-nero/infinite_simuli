import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../theme/text_styles.dart';

class OverlayTextEditor extends StatefulWidget {
  final String initialText;
  final Function(String text, double size, Color color, String fontFamily)
  onChanged;

  const OverlayTextEditor({
    super.key,
    required this.initialText,
    required this.onChanged,
  });

  @override
  State<OverlayTextEditor> createState() => _OverlayTextEditorState();
}

class _OverlayTextEditorState extends State<OverlayTextEditor> {
  late TextEditingController _controller;
  double _fontSize = 32;
  Color _color = AppColors.textPrimary;
  String _fontFamily = 'Roboto';

  final List<String> _fonts = ['Roboto', 'Arial', 'Montserrat', 'Lobster'];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _notifyChange() {
    widget.onChanged(_controller.text, _fontSize, _color, _fontFamily);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.overlay,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _controller,
            style: AppTextStyles.body.copyWith(color: _color),
            decoration: const InputDecoration(
              hintText: 'Enter overlay text...',
              border: InputBorder.none,
            ),
            onChanged: (_) => _notifyChange(),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              // Font size slider
              Expanded(
                child: Slider(
                  min: 12,
                  max: 64,
                  value: _fontSize,
                  activeColor: AppColors.accent,
                  onChanged: (v) {
                    setState(() => _fontSize = v);
                    _notifyChange();
                  },
                ),
              ),
              // Color picker button
              IconButton(
                icon: const Icon(Icons.color_lens, color: AppColors.accent),
                onPressed: () async {
                  final picked = await showDialog<Color>(
                    context: context,
                    builder: (_) => _ColorPickerDialog(current: _color),
                  );
                  if (picked != null) {
                    setState(() => _color = picked);
                    _notifyChange();
                  }
                },
              ),
              // Font dropdown
              DropdownButton<String>(
                selectedItemBuilder: (context) => _fonts.map((font) {
                  return Center(
                    child: Text(
                      font,
                      style: TextStyle(
                        fontFamily: font,
                        fontSize: 14,
                        color: Colors.white, // Selected value color
                      ),
                    ),
                  );
                }).toList(),
                value: _fontFamily,
                dropdownColor: AppColors.background,
                items: _fonts
                    .map(
                      (font) => DropdownMenuItem(
                        value: font,
                        child: Text(
                          font,
                          style: TextStyle(fontFamily: font, fontSize: 14),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (font) {
                  setState(() => _fontFamily = font!);
                  _notifyChange();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ColorPickerDialog extends StatelessWidget {
  final Color current;
  const _ColorPickerDialog({required this.current});

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.white,
      Colors.black,
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.yellow,
      Colors.purple,
    ];

    return AlertDialog(
      title: const Text('Pick text color'),
      content: Wrap(
        spacing: 8,
        children: colors
            .map(
              (c) => GestureDetector(
                onTap: () => Navigator.pop(context, c),
                child: CircleAvatar(backgroundColor: c),
              ),
            )
            .toList(),
      ),
    );
  }
}
