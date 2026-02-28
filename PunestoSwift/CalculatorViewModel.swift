import Foundation

class CalculatorViewModel: ObservableObject {
    @Published var displayValue: String = "0"
    
    private var currentNumber: Double = 0
    private var previousNumber: Double = 0
    private var currentOperation: Operation? = nil
    private var isTypingNumber: Bool = false
    private var hasDecimal: Bool = false
    
    enum Operation {
        case add, subtract, multiply, divide
    }
    
    func buttonTapped(_ button: CalculatorButton) {
        switch button {
        case .zero, .one, .two, .three, .four, .five, .six, .seven, .eight, .nine:
            handleNumber(button.rawValue)
        case .decimal:
            handleDecimal()
        case .add:
            handleOperation(.add)
        case .subtract:
            handleOperation(.subtract)
        case .multiply:
            handleOperation(.multiply)
        case .divide:
            handleOperation(.divide)
        case .equals:
            handleEquals()
        case .clear:
            handleClear()
        case .negative:
            handleNegative()
        case .percent:
            handlePercent()
        }
    }
    
    private func handleNumber(_ number: String) {
        if isTypingNumber {
            if displayValue == "0" && number == "0" {
                return
            }
            displayValue += number
        } else {
            displayValue = number
            isTypingNumber = true
        }
        currentNumber = Double(displayValue) ?? 0
    }
    
    private func handleDecimal() {
        if !hasDecimal {
            if !isTypingNumber {
                displayValue = "0"
                isTypingNumber = true
            }
            displayValue += "."
            hasDecimal = true
        }
    }
    
    private func handleOperation(_ operation: Operation) {
        if isTypingNumber && currentOperation != nil {
            handleEquals()
        }
        previousNumber = Double(displayValue) ?? 0
        currentOperation = operation
        isTypingNumber = false
        hasDecimal = false
    }
    
    private func handleEquals() {
        guard let operation = currentOperation else { return }
        currentNumber = Double(displayValue) ?? 0
        
        var result: Double
        switch operation {
        case .add:
            result = previousNumber + currentNumber
        case .subtract:
            result = previousNumber - currentNumber
        case .multiply:
            result = previousNumber * currentNumber
        case .divide:
            if currentNumber == 0 {
                displayValue = "Error"
                currentOperation = nil
                isTypingNumber = false
                hasDecimal = false
                return
            }
            result = previousNumber / currentNumber
        }
        
        displayValue = formatResult(result)
        previousNumber = result
        currentOperation = nil
        isTypingNumber = false
        hasDecimal = displayValue.contains(".")
    }
    
    private func handleClear() {
        displayValue = "0"
        currentNumber = 0
        previousNumber = 0
        currentOperation = nil
        isTypingNumber = false
        hasDecimal = false
    }
    
    private func handleNegative() {
        if let value = Double(displayValue) {
            let result = -value
            displayValue = formatResult(result)
            currentNumber = result
        }
    }
    
    private func handlePercent() {
        if let value = Double(displayValue) {
            let result = value / 100.0
            displayValue = formatResult(result)
            currentNumber = result
        }
    }
    
    private func formatResult(_ result: Double) -> String {
        if result.truncatingRemainder(dividingBy: 1) == 0 && !result.isInfinite && !result.isNaN {
            return String(format: "%.0f", result)
        }
        return String(result)
    }
}