import SwiftUI
import TodoCore

@main
struct TodoApp_watchOS: App {
    @State private var store = TodoStore()

    var body: some Scene {
        WindowGroup {
            ContentView(store: store)
        }
    }
}
