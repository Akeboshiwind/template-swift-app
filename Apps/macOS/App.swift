import SwiftUI
import TodoCore

@main
struct TodoApp_macOS: App {
    @State private var store = TodoStore()

    var body: some Scene {
        WindowGroup {
            ContentView(store: store)
        }
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 400, height: 500)

        #if os(macOS)
        Settings {
            Text("Settings")
                .padding()
        }
        #endif
    }
}
