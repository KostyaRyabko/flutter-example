import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showCustomActionSheet({
  required BuildContext context,
  required void Function() onReport,
  required void Function() onBlock,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (ctx) => const _CustomActionSheet(),
  ).then((value) {
    if (value == 'report') onReport();
    if (value == 'block') onBlock();
  });
}

class _CustomActionSheet extends StatelessWidget {
  const _CustomActionSheet();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ActionGroup(
              children: [
                _ActionItem(
                  icon: CupertinoIcons.exclamationmark_triangle,
                  text: "Report this person",
                  onTap: () => Navigator.pop(context, 'report'),
                ),
                _ActionItem(
                  icon: CupertinoIcons.clear_circled,
                  text: "Block this account",
                  isDestructive: true,
                  onTap: () => Navigator.pop(context, 'block'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _ActionGroup(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: CupertinoColors.activeBlue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionGroup extends StatelessWidget {
  final List<Widget> children;

  const _ActionGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(children: children),
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isDestructive;
  final VoidCallback onTap;

  const _ActionItem({
    required this.icon,
    required this.text,
    this.isDestructive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        isDestructive ? CupertinoColors.systemRed : CupertinoColors.label;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: CupertinoColors.systemGrey4, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 12),
            Text(text, style: TextStyle(fontSize: 17, color: color)),
          ],
        ),
      ),
    );
  }
}
