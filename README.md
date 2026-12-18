# Калькулятор

Flutter-приложение для арифметических операций, тригонометрии и факториала.

## Диаграмма всей системы до рефакторинга

За основу взят первый коммит `ff8e97b`. Он предшествует переходу на `ArithmeticOperation`, выделению состояния ошибки и инкапсуляции полей вычисления. Диаграмма охватывает все собственные классы приложения из `lib/`. Точка входа и базовые классы Flutter показаны для контекста.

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

`MyApp` задаёт тему и открывает экран калькулятора. Состояние экрана строит клавиатуру и дисплей, передаёт подписи нажатых кнопок в `press()` и читает `display` и `expression`. `CalculatorState` обрабатывает ввод, арифметику, тригонометрию, факториал, форматирование и ошибки.

Исходники диаграммы: [main.dart](https://github.com/wepopbottles/lab1_calculator/blob/ff8e97bb87729a322e23ffed8e5c6673f491c8b9/lib/main.dart), [calculator_page.dart](https://github.com/wepopbottles/lab1_calculator/blob/ff8e97bb87729a322e23ffed8e5c6673f491c8b9/lib/calculator_page.dart), [calculator_state.dart](https://github.com/wepopbottles/lab1_calculator/blob/ff8e97bb87729a322e23ffed8e5c6673f491c8b9/lib/state/calculator_state.dart).
