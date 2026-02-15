import SwiftUI

struct ContentView: View {
	// 1. THE BRAIN: This variable controls the animation state
	@State private var isPulsing = false

	var body: some View {
			ZStack {
				Color.black.ignoresSafeArea()

				Capsule()
					.fill(isPulsing ? Color.orange : Color.blue)
					.frame(width: 250, height: 100)
					.scaleEffect(isPulsing ? 1.2 : 1.0)
					.animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPulsing) // A "bouncy" spring physics animation
					.onTapGesture {
						isPulsing.toggle() // This flips the switch every time you click
					}
			}
		
		}
}

#Preview {
	ContentView()
}
