import SwiftUI

struct CalculatorView: View {
    @StateObject private var viewModel = CalculatorViewModel()
    
    let buttons: [[CalculatorButton]] = [
        [.clear, .negative, .percent, .divide],
        [.seven, .eight, .nine, .multiply],
        [.four, .five, .six, .subtract],
        [.one, .two, .three, .add],
        [.zero, .decimal, .equals]
    ]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 12) {
                Spacer()
                
                // Display
                HStack {
                    Spacer()
                    Text(viewModel.displayValue)
                        .font(.system(size: 64, weight: .light))
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                        .padding(.horizontal, 24)
                }
                
                // Buttons
                ForEach(buttons, id: \.[self]) { row in
                    HStack(spacing: 12) {
                        ForEach(row, id: \.[self]) { button in
                            CalculatorButtonView(button: button) {
                                viewModel.buttonTapped(button)
                            }
                        }
                    }
                }
            }
            .padding(.bottom, 24)
        }
    }
}

struct CalculatorButtonView: View {
    let button: CalculatorButton
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(button.title)
                .font(.system(size: 32, weight: .medium))
                .foregroundColor(button.foregroundColor)
                .frame(
                    width: button == .zero ? 170 : 75,
                    height: 75
                )
                .background(button.backgroundColor)
                .cornerRadius(37.5)
        }
    }
}

#Preview {
    CalculatorView()
}