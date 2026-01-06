import SwiftUI
import TodoCore

struct ContentView: View {
    @Bindable var store: TodoStore
    @State private var showingAddView = false

    var body: some View {
        NavigationStack {
            Group {
                if store.todos.isEmpty {
                    VStack {
                        Image(systemName: "checklist")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        Text("No Todos")
                            .font(.headline)
                    }
                } else {
                    List {
                        ForEach(store.todos) { item in
                            TodoRowView(item: item) {
                                store.toggle(item)
                            }
                        }
                        .onDelete(perform: store.delete)
                    }
                }
            }
            .navigationTitle("Todos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddView = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddView) {
                AddTodoView(store: store)
            }
        }
    }
}

struct TodoRowView: View {
    let item: TodoItem
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(item.isCompleted ? .green : .gray)

                Text(item.title)
                    .strikethrough(item.isCompleted)
                    .lineLimit(2)
            }
        }
        .buttonStyle(.plain)
    }
}

struct AddTodoView: View {
    @Environment(\.dismiss) private var dismiss
    var store: TodoStore
    @State private var title = ""

    var body: some View {
        VStack {
            TextField("Todo", text: $title)

            Button("Add") {
                if !title.isEmpty {
                    store.add(title: title)
                    dismiss()
                }
            }
            .disabled(title.isEmpty)
        }
        .navigationTitle("New Todo")
    }
}

#Preview {
    ContentView(store: TodoStore())
}
