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

Диаграмма охватывает все классы и перечисления приложения в `lib/` на коммите `02b3301` ветки `final/refactored`. Точка входа и базовые классы Flutter показаны для контекста.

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
        -int _resultDecimalPlaces
        -int _maxFactorialInput
        -String _displayValue
        -bool _hasError
        -String _expression
        -double? _first
        -ArithmeticOperation? _op
        -bool _newNumber
        +String display
        +String expression
        +press(CalculatorKey key)
        +addDigit(String digit)
        +setOperation(ArithmeticOperation operation)
        +equals()
        -_evaluatePendingOperation(left, operation)
        +calculate(a, b, ArithmeticOperation operation)
        +calculateTrig(name, calculate)
        +cosinus()
        +sinus()
        +factorial()
        +format(number)
        +handleDivisionByZero()
        +changeSign()
        +backspace()
        +clear()
    }
    class CalculatorKey {
        <<enumeration>>
        zero, one, two, three, four, five, six, seven, eight, nine
        decimal, add, subtract, multiply, divide
        equals, clear, backspace, changeSign, cosine, sine, factorial
        -String? _label
        -String? _number
        +ArithmeticOperation? operation
        +String label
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
```

Экран собирает дисплей и клавиатуру отдельными методами. Клавиатура передаёт `CalculatorKey`, а состояние хранит ожидающую операцию как `ArithmeticOperation`. Выражение и результат доступны экрану через геттеры. Признак ошибки хранится отдельно, а разбор второго операнда и вычисление выполняет общий метод. `factorial()` вычисляет точный результат через `BigInt` для аргументов от 0 до 170.

[Исходники итоговой системы в final/refactored](https://github.com/wepopbottles/lab1_calculator/tree/02b3301b97647078688a7e11a4a94bef7a742b0c/lib)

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
