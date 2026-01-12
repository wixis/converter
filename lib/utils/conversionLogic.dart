class ConversionLogic {
  //время
  static const Map<String, double> timeUnits = {
    'Секунда': 1,
    'Минута': 60,
    'Час': 3600,
    'День': 86400,
    'Неделя': 604800,
  };

  static double convertTime(
      double value,
      String fromUnit,
      String toUnit,
      ) {
    double valueInSeconds = value * (timeUnits[fromUnit] ?? 1);
    return valueInSeconds / (timeUnits[toUnit] ?? 1);
    //секунды
  }

  // длина
  static const Map<String, double> lengthUnits = {
    'Миллиметр': 0.001,
    'Сантиметр': 0.01,
    'Метр': 1,
    'Километр': 1000,
    'Миля': 1609.34,
  };

  static double convertLength(
      double value,
      String fromUnit,
      String toUnit,
      ) {
    double valueInMeters = value * (lengthUnits[fromUnit] ?? 1);
    return valueInMeters / (lengthUnits[toUnit] ?? 1);
    //метры
  }

  // масса
  static const Map<String, double> weightUnits = {
    'Миллиграмм': 0.000001,
    'Грамм': 0.001,
    'Килограмм': 1,
    'Тонна': 1000,
    'Килотонна': 1000000,
  };

  static double convertWeight(
      double value,
      String fromUnit,
      String toUnit,
      ) {
    double valueInKg = value * (weightUnits[fromUnit] ?? 1);
    return valueInKg / (weightUnits[toUnit] ?? 1);
    //килограммы
  }

  // спид КЧАУ
  static const Map<String, double> speedUnits = {
    'м/с': 1,
    'км/ч': 0.277778,
    'км/мин': 16.6667,
    'м/мин': 0.01667,
    'миля/ч': 0.44704,
    'узел': 0.51444,
  };

  static double convertSpeed(
      double value,
      String fromUnit,
      String toUnit,
      ) {
    double valueInMeterPerSecond = value * (speedUnits[fromUnit] ?? 1);
    return valueInMeterPerSecond / (speedUnits[toUnit] ?? 1);
    //метры/сек
  }

  // валюта
  static const Map<String, double> currencyUnits = {
    'Рубль': 1,
    'Доллар': 78.23,
    'Евро': 92.09,
    'Юань': 11.16,
    'Йена': 50.05,
  };

  static double convertCurrency(
      double value,
      String fromUnit,
      String toUnit,
      ) {
    double valueInRubles = value * (currencyUnits[fromUnit] ?? 1);
    return valueInRubles / (currencyUnits[toUnit] ?? 1);
    //рубль
  }

  // информация
  static const Map<String, double> informationUnits = {
    'Бит': 0.125,  //1/8 baita
    'Байт': 1,
    'Килобайт': 1024,
    'Мегабайт': 1024 * 1024,
    'Гигабайт': 1024 * 1024 * 1024,
    'Терабайт': 1024 * 1024 * 1024 * 1024,
  };

  static double convertInformation(
      double value,
      String fromUnit,
      String toUnit,
      ) {
    double valueInBytes = value * (informationUnits[fromUnit] ?? 1);
    return valueInBytes / (informationUnits[toUnit] ?? 1);
    //байты
  }


  //основная функция конвертера
  static double convert(
      double value,
      String type,
      String fromUnit,
      String toUnit,
      ) {
    switch (type) {
      case 'time':
        return convertTime(value, fromUnit, toUnit);
      case 'length':
        return convertLength(value, fromUnit, toUnit);
      case 'weight':
        return convertWeight(value, fromUnit, toUnit);
      case 'speed':
        return convertSpeed(value, fromUnit, toUnit);
      case 'currency':
        return convertCurrency(value, fromUnit, toUnit);
      case 'information':
        return convertInformation(value, fromUnit, toUnit);
      default:
        return 0;
    }
  }

  //получить список единиц для каждого типа
  static List<String> getUnitsForType(String type) {
    switch (type) {
      case 'time':
        return timeUnits.keys.toList();
      case 'length':
        return lengthUnits.keys.toList();
      case 'weight':
        return weightUnits.keys.toList();
      case 'speed':
        return speedUnits.keys.toList();
      case 'currency':
        return currencyUnits.keys.toList();
      case 'information':
        return informationUnits.keys.toList();
      default:
        return [];
    }
  }
}
