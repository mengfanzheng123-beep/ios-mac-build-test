import SwiftUI

@main
struct BuildTestApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var taps = 0
    var body: some View {
        VStack(spacing: 24) {
            Text("编译测试")
                .font(.largeTitle).bold()
            Text("这个 App 由 GitHub 的 Mac 自动编译")
                .foregroundColor(.secondary)
            Button(action: { taps += 1 }) {
                Text(taps == 0 ? "点我" : "已点 \(taps) 次")
                    .font(.title2)
                    .padding(.horizontal, 32).padding(.vertical, 12)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
    }
}
