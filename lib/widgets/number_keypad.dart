import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// On-screen number keypad — faster and more game-like than the
/// system keyboard on mobile, and works identically on web.
class NumberKeypad extends StatelessWidget {
  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final VoidCallback onSubmit;
  final Color color;

  const NumberKeypad({
    super.key,
    required this.onDigit,
    required this.onBackspace,
    required this.onSubmit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    Widget key(String label, VoidCallback onTap, {bool filled = false}) {
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: SizedBox(
            height: 56,
            child: filled
                ? ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: onTap,
                    child: Text(label,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87)),
                  )
                : OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      side: BorderSide(color: color),
                    ),
                    onPressed: onTap,
                    child: Text(label,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
          ),
        ),
      );
    }

    Widget row(List<Widget> children) => Row(children: children);

    return Column(
      children: [
        row([key('1', () => onDigit('1')), key('2', () => onDigit('2')), key('3', () => onDigit('3'))]),
        row([key('4', () => onDigit('4')), key('5', () => onDigit('5')), key('6', () => onDigit('6'))]),
        row([key('7', () => onDigit('7')), key('8', () => onDigit('8')), key('9', () => onDigit('9'))]),
        row([
          key('⌫', onBackspace),
          key('0', () => onDigit('0')),
          key(AppLocalizations.of(context)!.check, onSubmit, filled: true),
        ]),
      ],
    );
  }
}
