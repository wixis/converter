import 'package:flutter/material.dart';
import 'package:converter/utils/conversionLogic.dart';

class InformationConverter extends StatefulWidget {
  const InformationConverter({Key? key}) : super(key: key);

  @override
  // ИСПРАВЛЕНО ЗДЕСЬ:
  State<InformationConverter> createState() => _InformationConverterState();
}

class _InformationConverterState extends State<InformationConverter> {
  late List<String> units;
  late String fromUnit;
  late String toUnit;

  String inputValue = '';
  String resultValue = '';

  @override
  void initState() {
    super.initState();
    units = ConversionLogic.getUnitsForType('information');
    fromUnit = units[0];
    toUnit = units[1];
  }

  void performConversion() {
    if (inputValue.isEmpty) {
      setState(() {
        resultValue = '';
      });
      return;
    }

    double? value = double.tryParse(inputValue);
    if (value == null) {
      setState(() {
        resultValue = 'Ошибка ввода';
      });
      return;
    }

    double result = ConversionLogic.convertInformation(value, fromUnit, toUnit);

    setState(() {
      // Убираем лишние нули
      resultValue = result.toStringAsFixed(6).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    });
  }

  void swapUnits() {
    setState(() {
      String temp = fromUnit;
      fromUnit = toUnit;
      toUnit = temp;

      if (inputValue.isNotEmpty) {
        performConversion();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Информация'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _buildConverterUI(),
    );
  }

  Widget _buildConverterUI() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Из',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.green[600]!, width: 2), // ← ЗЕЛЁНАЯ РАМКА
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButton<String>(
                        value: fromUnit,
                        isExpanded: true,
                        underline: const SizedBox(),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              fromUnit = value;
                            });
                            if (inputValue.isNotEmpty) {
                              performConversion();
                            }
                          }
                        },
                        items: units
                            .map((unit) => DropdownMenuItem(
                          value: unit,
                          child: Text(unit),
                        ))
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const SizedBox(height: 24),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.green[600],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      onPressed: swapUnits,
                      icon: const Icon(
                        Icons.swap_horiz,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'В',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.green[600]!, width: 2), // ← ЗЕЛЁНАЯ РАМКА (была зелёный фон)
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButton<String>(
                        value: toUnit,
                        isExpanded: true,
                        underline: const SizedBox(),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              toUnit = value;
                            });
                            if (inputValue.isNotEmpty) {
                              performConversion();
                            }
                          }
                        },
                        items: units
                            .map((unit) => DropdownMenuItem(
                          value: unit,
                          child: Text(unit),
                        ))
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          TextField(
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (value) {
              inputValue = value;
              performConversion();
            },
            decoration: InputDecoration(
              hintText: 'Введите значение',
              labelText: 'Ввод',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Colors.green, // ← Изменено с teal на green
                  width: 2,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green[50],
              border: Border.all(color: Colors.green[600]!, width: 2), // ← ЗЕЛЁНАЯ РАМКА
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Результат',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  resultValue.isEmpty ? '0' : resultValue,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.green, // ← Изменено с teal на green
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  toUnit,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
