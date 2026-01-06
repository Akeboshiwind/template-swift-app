import Foundation
import Observation
import SwiftUI

@Observable
public final class TodoStore: @unchecked Sendable {
    public var todos: [TodoItem] = []

    private let saveKey = "todos"
    private let defaults: UserDefaults

    public init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        load()
    }

    public func add(title: String) {
        let item = TodoItem(title: title)
        todos.append(item)
        save()
    }

    public func toggle(_ item: TodoItem) {
        if let index = todos.firstIndex(where: { $0.id == item.id }) {
            todos[index].isCompleted.toggle()
            save()
        }
    }

    public func delete(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
        save()
    }

    public func delete(_ item: TodoItem) {
        todos.removeAll { $0.id == item.id }
        save()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(todos) {
            defaults.set(data, forKey: saveKey)
        }
    }

    private func load() {
        if let data = defaults.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([TodoItem].self, from: data) {
            todos = decoded
        }
    }

    // Computed properties for widgets/complications
    public var pendingCount: Int {
        todos.filter { !$0.isCompleted }.count
    }

    public var completedCount: Int {
        todos.filter { $0.isCompleted }.count
    }

    public var pendingTodos: [TodoItem] {
        todos.filter { !$0.isCompleted }
    }
}
