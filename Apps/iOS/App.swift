import SwiftUI
import TodoCore

@main
struct TodoApp_iOS: App {
    @State private var store = TodoStore()

    var body: some Scene {
        WindowGroup {
            ContentView(store: store)
        }
    }
}
