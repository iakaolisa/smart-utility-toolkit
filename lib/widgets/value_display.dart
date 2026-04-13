import 'package:flutter/material.dart';

class ValueDisplay extends StatelessWidget {
  final String value;
  final String unit;
  final VoidCallback onUnitTap;

  const ValueDisplay({
    super.key,
    required this.value,
    required this.unit,
    required this.onUnitTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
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
      ),
    );
  }
}
