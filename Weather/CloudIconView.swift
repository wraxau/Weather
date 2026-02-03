import SwiftUI

struct CloudIconView: View {
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            HStack(spacing: 4) {
                Circle().frame(width: 16, height: 16)
                Circle().frame(width: 24, height: 24)
                Circle().frame(width: 16, height: 16)
            }
            .foregroundColor(.white)
            .padding(4)
            
            HStack(spacing: 8) {
                ForEach(0..<3) { i in
                    Capsule()
                        .fill(Color.blue)
                        .frame(width: 2.5, height: 12)
                        .opacity(isAnimating ? 1.0 : 0.2)
                        .offset(y: isAnimating ? 5 : -10)
                        .animation(
                            .easeInOut(duration: 0.6)
                            .repeatForever()
                            .delay(Double(i) * 0.2),
                            value: isAnimating
                        )
                }
            }
            .offset(y: 10)
        }
        .onAppear {
            isAnimating = true
        }
    }
}

#Preview {
    CloudIconView()
        .frame(width: 80, height: 80)
        .background(Color.blue.opacity(0.1))
        .cornerRadius(20)
}
