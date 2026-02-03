import SwiftUI

struct SkeletonView: View {
    var body: some View {
        VStack(spacing: 24) {
            Circle()
                .fill(skeletonGradient)
                .frame(width: 80, height: 80)
                .shadow(radius: 5)
            
            // Город
            RoundedRectangle(cornerRadius: 8)
                .fill(skeletonGradient)
                .frame(width: 120, height: 32)
            
            // Температура
            RoundedRectangle(cornerRadius: 8)
                .fill(skeletonGradient)
                .frame(width: 100, height: 64)
            
            // Описание
            RoundedRectangle(cornerRadius: 8)
                .fill(skeletonGradient)
                .frame(width: 180, height: 20)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
        .overlay {
            GeometryReader { geometry in
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.white.opacity(0.1),
                                Color.white.opacity(0.4),
                                Color.white.opacity(0.1)
                            ]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: 80, height: geometry.size.height)
                    .offset(x: -90)
                    .animation(
                        .linear(duration: 1.2)
                        .repeatForever(autoreverses: false),
                        value: true
                    )
            }
            .mask {
                RoundedRectangle(cornerRadius: 24)
            }
        }
    }
    
    private var skeletonGradient: some ShapeStyle {
        LinearGradient(
            gradient: Gradient(colors: [
                Color.gray.opacity(0.15),
                Color.gray.opacity(0.25),
                Color.gray.opacity(0.15)
            ]),
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

#Preview {
    SkeletonView()
        .padding()
        .background(Color.blue.opacity(0.1))
}
