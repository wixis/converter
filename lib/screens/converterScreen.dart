import 'package:flutter/material.dart';
import 'package:converter/converters/timeConverter.dart';
import 'package:converter/converters/lengthConverter.dart';
import 'package:converter/converters/weightConverter.dart';
import 'package:converter/converters/speedConverter.dart';
import 'package:converter/converters/currencyConverter.dart';
import 'package:converter/converters/informationConverter.dart';

class ConverterScreen extends StatelessWidget {
  final String type;
  final String name;

  const ConverterScreen({
    Key? key,
    required this.type,
    required this.name,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // в зависимости от типа открываем нужный конвертер
    switch (type) {
      case 'time':
        return const TimeConverter();
      case 'length':
        return const LengthConverter();
      case 'weight':
        return const WeightConverter();
      case 'speed':
        return const SpeedConverter();
      case 'currency':
        return const CurrencyConverter();
      case 'information':
        return const InformationConverter();
      default:
        return Scaffold(
          appBar: AppBar(title: const Text('Error')),
          body: const Center(child: Text('Unknown converter type')),
        );
    }
  }
}
