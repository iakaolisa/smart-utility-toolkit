import 'package:flutter/material.dart';

class ValueInput extends StatelessWidget {
  final String value;
  final String unit;
  final VoidCallback onUnitTap;

  const ValueInput({
    super.key,
    required this.value,
    required this.unit,
    required this.onUnitTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.orange,
            width: 1.5,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              clipBehavior: .hardEdge,
              scrollDirection: .horizontal,
              child: Row(
                children: [
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: .w300,
                      color: Colors.white,
                    ),
                  ),
                  const _BlinkingCursor(),
                ],
              ),
            ),
          ),
          SizedBox(width: 12),
          SizedBox(
            width: 120,
            child: Material(
              color: Colors.transparent,
              clipBehavior: .hardEdge,
              child: InkWell(
                borderRadius: .circular(8),
                onTap: onUnitTap,
                child: Padding(
                  padding: const .all(4),
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      Expanded(
                        child: Text(
                          unit,
                          style: const TextStyle(
                            color: Color(0XFFCACACA),
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down,
                        size: 24,
                        color: Color(0XFFCACACA),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor> {
  bool visible = true;

  @override
  void initState() {
    super.initState();

    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return false;
      setState(() => visible = !visible);
      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: visible ? 1 : 0,
      child: Container(
        margin: const EdgeInsets.only(left: 4),
        width: 1,
        height: 40,
        color: Colors.white,
      ),
    );
  }
}
