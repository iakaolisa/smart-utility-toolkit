import 'package:flutter/material.dart';
import 'package:unit_converter/widgets/botton_values.dart';
import 'package:unit_converter/widgets/category_selector.dart';
import 'package:unit_converter/widgets/value_display.dart';
import 'package:unit_converter/widgets/value_input.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  int selectedCategory = 0;

  List<String> categories = ['Temperature', 'Volume', 'Area', 'Time'];

  Map<String, List<String>> unitsMap = {
    'Temperature': ['Celsius', 'Fahrenheit', 'Kelvin'],
    'Volume': ['Liters', 'Milliliters', 'Gallons'],
    'Area': ['Square meters', 'Square kilometers'],
    'Time': ['Seconds', 'Minutes', 'Hours'],
  };

  String top = '';
  String bottom = '';

  String topUnit = 'Celsius';
  String bottomUnit = 'Fahrenheit';

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text(
          'Smart Utility Toolkit',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 52),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CategorySelector(
                categories: categories,
                selectedIndex: selectedCategory,
                onTap: (index) {
                  setState(() {
                    selectedCategory = index;
                    final units = unitsMap[categories[index]]!;
                    topUnit = units[0];
                    bottomUnit = units[1];
                    top = '';
                    bottom = '';
                  });
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    ValueInput(
                      value: top.isEmpty ? '0' : top,
                      unit: topUnit,
                      onUnitTap: () {
                        _showUnitPicker(isTop: true);
                      },
                    ),
                    const SizedBox(height: 12),
                    ValueDisplay(
                      value: bottom.isEmpty ? '0' : bottom,
                      unit: bottomUnit,
                      onUnitTap: () {
                        _showUnitPicker(isTop: false);
                      },
                    ),
                  ],
                ),
              ),
            ),
            Wrap(
              children: Btn.buttonValues.map((value) {
                return SizedBox(
                  width: value == Btn.n0
                      ? screenSize.width * 0.75
                      : screenSize.width / 4,
                  height: screenSize.width / 4,
                  child: _button(value),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _button(String value) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Material(
        clipBehavior: Clip.hardEdge,
        color: _btnColor(value),
        shape: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white24),
          borderRadius: BorderRadius.circular(100),
        ),
        child: InkWell(
          onTap: () => _btnTap(value),
          child: Center(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _btnColor(String value) {
    return [Btn.del, Btn.clr, Btn.subtract, Btn.dot].contains(value)
        ? Colors.orange
        : const Color(0xFF383838);
  }

  void _btnTap(String value) {
    setState(() {
      if (_isNumber(value)) {
        _handleNumber(value);
      } else if (value == Btn.dot) {
        _handleDot();
      } else if (value == Btn.subtract) {
        _handleMinus();
      } else if (value == Btn.del) {
        _handleDelete();
      } else if (value == Btn.clr) {
        top = '';
        bottom = '';
      }
      _calculate();
    });
  }

  bool _isNumber(String value) {
    return int.tryParse(value) != null;
  }

  void _handleNumber(String value) {
    if (top == '0') {
      top = value;
    } else {
      top += value;
    }
  }

  void _handleDot() {
    if (top.contains('.')) return;

    if (top.isEmpty || top == '-') {
      top += '0.';
    } else {
      top += '.';
    }
  }

  void _handleMinus() {
    if (top.isEmpty) {
      top = '-';
    }
  }

  void _handleDelete() {
    if (top.isEmpty) return;
    top = top.substring(0, top.length - 1);
  }

  void _calculate() {
    double? input = double.tryParse(top);
    if (input == null) {
      bottom = '';
      return;
    }

    final category = categories[selectedCategory];
    double result = 0;

    if (category == 'Temperature') {
      result = _convertTemperature(input, topUnit, bottomUnit);
    } else if (category == 'Volume') {
      result = _convertVolume(input, topUnit, bottomUnit);
    } else if (category == 'Area') {
      result = _convertArea(input, topUnit, bottomUnit);
    } else if (category == 'Time') {
      result = _convertTime(input, topUnit, bottomUnit);
    }

    bottom = result.toStringAsFixed(2);
  }

  double _convertTemperature(double v, String from, String to) {
    double c;
    if (from == 'Celsius') {
      c = v;
    } else if (from == 'Fahrenheit') {
      c = (v - 32) * 5 / 9;
    } else {
      c = v - 273.15;
    }

    if (to == 'Celsius') return c;
    if (to == 'Fahrenheit') return (c * 9 / 5) + 32;
    return c + 273.15;
  }

  double _convertVolume(double v, String from, String to) {
    Map<String, double> map = {
      'Liters': 1,
      'Milliliters': 0.001,
      'Gallons': 3.785,
    };

    double base = v * map[from]!;
    return base / map[to]!;
  }

  double _convertArea(double v, String from, String to) {
    Map<String, double> map = {
      'Square meters': 1,
      'Square kilometers': 1000000,
    };

    double base = v * map[from]!;
    return base / map[to]!;
  }

  double _convertTime(double v, String from, String to) {
    Map<String, double> map = {
      'Seconds': 1,
      'Minutes': 60,
      'Hours': 3600,
    };

    double base = v * map[from]!;
    return base / map[to]!;
  }

  void _showUnitPicker({required bool isTop}) {
    final units = unitsMap[categories[selectedCategory]]!;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      builder: (context) {
        return ListView(
          children: units.map((unit) {
            final selected = isTop ? unit == topUnit : unit == bottomUnit;

            return ListTile(
              title: Text(
                unit,
                style: const TextStyle(color: Colors.white),
              ),
              trailing: selected
                  ? const Icon(Icons.check, color: Colors.orange)
                  : null,
              onTap: () {
                setState(() {
                  if (isTop) {
                    topUnit = unit;
                  } else {
                    bottomUnit = unit;
                  }
                  _calculate();
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }
}
