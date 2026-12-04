import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: "swift")
                .font(.system(size: 72, weight: .semibold))
                .foregroundStyle(.orange)

            Text("Hello from the cloud!")
                .font(.title2.bold())

            Text("Built on a GitHub macOS runner.")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
