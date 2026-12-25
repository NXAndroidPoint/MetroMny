import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

const purple = AppTheme.purple;
const palePurple = AppTheme.pale;
const ink = AppTheme.ink;
const muted = AppTheme.muted;

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool enabled;
  const PrimaryButton({super.key, required this.text, required this.onPressed, this.enabled = true});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 54,
    child: ElevatedButton(
      onPressed: enabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: purple,
        disabledBackgroundColor: const Color(0xFFD5D5D5),
        foregroundColor: Colors.white,
        elevation: 0,
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
      ),
      child: Text(text),
    ),
  );
}

class ChoiceChips extends StatelessWidget {
  final List<String> items;
  final String? selected;
  final ValueChanged<String> onSelected;
  const ChoiceChips({super.key, required this.items, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 10, runSpacing: 12,
    children: items.map((item) {
      final active = item == selected;
      return InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: () => onSelected(item),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          decoration: BoxDecoration(
            color: active ? palePurple : Colors.white,
            border: Border.all(color: active ? purple : AppTheme.line, width: 1.3),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(item, style: TextStyle(fontSize: 15, color: active ? purple : ink, fontWeight: active ? FontWeight.w700 : FontWeight.w400)),
        ),
      );
    }).toList(),
  );
}

class MultiChoiceChips extends StatefulWidget {
  final List<String> items;
  final Set<String> selected;
  final ValueChanged<Set<String>> onChanged;
  const MultiChoiceChips({super.key, required this.items, required this.selected, required this.onChanged});

  @override
  State<MultiChoiceChips> createState() => _MultiChoiceChipsState();
}

class _MultiChoiceChipsState extends State<MultiChoiceChips> {
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 9, runSpacing: 11,
    children: widget.items.map((item) {
      final active = widget.selected.contains(item);
      return InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: () {
          final next = Set<String>.from(widget.selected);
          active ? next.remove(item) : next.add(item);
          widget.onChanged(next);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: active ? palePurple : Colors.white,
            border: Border.all(color: active ? purple : AppTheme.line),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Text(active ? '$item  ×' : item, style: TextStyle(fontSize: 13, color: active ? purple : ink, fontWeight: active ? FontWeight.w600 : FontWeight.w400)),
        ),
      );
    }).toList(),
  );
}

class FormFieldBox extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscure;
  final TextInputType keyboardType;
  const FormFieldBox({super.key, required this.label, this.hint, this.controller, this.obscure = false, this.keyboardType = TextInputType.text});

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller, obscureText: obscure, keyboardType: keyboardType,
    decoration: InputDecoration(
      labelText: label, hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 19),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppTheme.line)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppTheme.line, width: 1.2)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: purple, width: 1.8)),
    ),
  );
}

class SelectBox extends StatelessWidget {
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  const SelectBox({super.key, required this.label, required this.value, required this.options, required this.onChanged});

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
    value: value,
    decoration: InputDecoration(
      labelText: label, contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: AppTheme.line, width: 1.2)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: purple, width: 1.8)),
    ),
    items: options.map((e) => DropdownMenuItem(value: e, child: Text(e, overflow: TextOverflow.ellipsis))).toList(),
    onChanged: (v) { if (v != null) onChanged(v); },
  );
}
