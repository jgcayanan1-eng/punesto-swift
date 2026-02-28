import SwiftUI

enum CalculatorButton: String, Hashable {
    case zero = "0"
    case one = "1"
    case two = "2"
    case three = "3"
    case four = "4"
    case five = "5"
    case six = "6"
    case seven = "7"
    case eight = "8"
    case nine = "9"
    case decimal = "."
    case add = "+"
    case subtract = "−"
    case multiply = "×"
    case divide = "÷"
    case equals = "="
    case clear = "AC"
    case negative = "+/−"
    case percent = "%"
    
    var title: String {
        return self.rawValue
    }
    
    var backgroundColor: Color {
        switch self {
        case .clear, .negative, .percent:
            return Color(.lightGray)
        case .add, .subtract, .multiply, .divide, .equals:
            return Color.orange
        default:
            return Color(.darkGray)
        }
    }
    
    var foregroundColor: Color {
        switch self {
        case .clear, .negative, .percent:
            return .black
        default:
            return .white
        }
    }
}