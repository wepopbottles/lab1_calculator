# Калькулятор

> **Лабораторная работа по дисциплине «Рефакторинг программного обеспечения»**

## Описание проекта

Flutter-приложение для сложения, вычитания, умножения, деления, вычисления синуса и косинуса в градусах и факториала. Результат и текущее выражение отображаются на экране калькулятора.

**Цель работы** — восстановить архитектуру исходного приложения, выявить запахи кода и провести рефакторинг с проверкой поведения тестами.

## Диаграммы классов

### Было

Диаграмма охватывает все классы приложения в `lib/` на первом коммите `ff8e97b`. Точка входа и базовые классы Flutter показаны для контекста.

```mermaid
classDiagram
    class EntryPoint {
        <<function>>
        main()
    }
    class StatelessWidget {
        <<Flutter>>
    }
    class StatefulWidget {
        <<Flutter>>
    }
    class State {
        <<Flutter>>
    }
    class MyApp {
        +build(context)
    }
    class CalculatorPage {
        +createState()
    }
    class CalculatorPageState["_CalculatorPageState"] {
        +calculator
        +buttons
        +operators
        +functionButtons
        +build(context)
    }
    class CalculatorState {
        +String display
        +String expression
        +double? first
        +String? op
        +bool newNumber
        +press(String button)
        +addDigit(String digit)
        +setOperation(String operation)
        +equals()
        +calculate(a, b, String operation)
        +calculateTrig(name, calculate)
        +cosinus()
        +sinus()
        +factorial()
        +format(number)
        +showError()
        +changeSign()
        +backspace()
        +clear()
    }
    EntryPoint ..> MyApp : запускает
    StatelessWidget <|-- MyApp
    StatefulWidget <|-- CalculatorPage
    State <|-- CalculatorPageState
    MyApp ..> CalculatorPage : задаёт домашний экран
    CalculatorPage ..> CalculatorPageState : создаёт
    CalculatorPageState *-- CalculatorState : хранит состояние вычисления
```

`MyApp` открывает экран калькулятора. Состояние экрана строит клавиатуру, передаёт нажатия в `CalculatorState` и выводит число и выражение. `CalculatorState` отвечает за ввод, вычисления, форматирование и обработку ошибок.

Исходники диаграммы: [main.dart](https://github.com/wepopbottles/lab1_calculator/blob/ff8e97bb87729a322e23ffed8e5c6673f491c8b9/lib/main.dart), [calculator_page.dart](https://github.com/wepopbottles/lab1_calculator/blob/ff8e97bb87729a322e23ffed8e5c6673f491c8b9/lib/calculator_page.dart), [calculator_state.dart](https://github.com/wepopbottles/lab1_calculator/blob/ff8e97bb87729a322e23ffed8e5c6673f491c8b9/lib/state/calculator_state.dart).


### Стало

Диаграмма охватывает классы, перечисления и модули приложения в `lib/` на коммите `e99dc3f` ветки `final/refactored`. Точка входа и базовые классы Flutter показаны для контекста.

```mermaid
classDiagram
    class EntryPoint {
        <<function>>
        main()
    }
    class StatelessWidget {
        <<Flutter>>
    }
    class StatefulWidget {
        <<Flutter>>
    }
    class State {
        <<Flutter>>
    }
    class MyApp {
        +build(context)
    }
    class CalculatorPage {
        +createState()
    }
    class CalculatorPageState["_CalculatorPageState"] {
        +calculator
        +buttons
        +operators
        +functionButtons
        +build(context)
        -_buildDisplay()
        -_buildKeyboard()
    }
    class CalculatorState {
        -String _displayValue
        -bool _hasError
        -String _expression
        -double? _first
        -ArithmeticOperation? _op
        -bool _newNumber
        +String display
        +String expression
        +press(CalculatorKey key)
        +equals()
    }
    class CalculatorKey {
        <<enumeration>>
        -String? _label
        -String? _number
        +ArithmeticOperation? operation
        +String label
    }
    class CalculatorComputation["calculator_computation.dart"] {
        <<module>>
        calculateArithmetic()
        calculateInDegrees()
        calculateFactorial()
    }
    class CalculatorFormat["calculator_format.dart"] {
        <<module>>
        formatResult()
    }
    class ArithmeticOperation {
        <<enumeration>>
        add
        subtract
        multiply
        divide
        +String symbol
    }
    EntryPoint ..> MyApp : запускает
    StatelessWidget <|-- MyApp
    StatefulWidget <|-- CalculatorPage
    State <|-- CalculatorPageState
    MyApp ..> CalculatorPage : задаёт домашний экран
    CalculatorPage ..> CalculatorPageState : создаёт
    CalculatorPageState *-- CalculatorState : хранит состояние вычисления
    CalculatorPageState --> CalculatorKey : размещает клавиши и передаёт команды
    CalculatorState ..> CalculatorKey : обрабатывает нажатия
    CalculatorState --> ArithmeticOperation : хранит ожидающую операцию
    CalculatorKey --> ArithmeticOperation : связывает арифметическую клавишу с операцией
    CalculatorState ..> CalculatorComputation : делегирует вычисления
    CalculatorState ..> CalculatorFormat : делегирует форматирование
    CalculatorComputation ..> ArithmeticOperation
```

Экран собирает дисплей и клавиатуру отдельными методами. Клавиатура передаёт `CalculatorKey`, а состояние хранит ожидающую операцию как `ArithmeticOperation`. Выражение и результат доступны экрану через геттеры. `CalculatorState` управляет вводом и состоянием ошибки. Арифметику, тригонометрию в градусах и факториал он делегирует функциям из `calculator_computation.dart`. Округление и текстовое представление числа задаёт `formatResult()` из `calculator_format.dart`. Факториал от 0 до 170 вычисляется точно через `BigInt`.

[Исходники итоговой системы в final/refactored](https://github.com/wepopbottles/lab1_calculator/tree/e99dc3fb259f1b23468b8d290927e6bd844df435/lib)

## Инструкция по запуску

### Требования

- Flutter SDK с Dart 3.13.7 или совместимой версией Dart 3
- Настроенное устройство, эмулятор или браузер из списка `flutter devices`

### Запуск

```bash
git clone https://github.com/wepopbottles/lab1_calculator.git
cd lab1_calculator
flutter pub get
flutter run
```

### Проверка

```bash
flutter test
flutter analyze
```
