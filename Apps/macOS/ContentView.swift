import SwiftUI
import TodoCore

struct ContentView: View {
    @Bindable var store: TodoStore
    @State private var newTodoTitle = ""
    @FocusState private var isInputFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            // Header with add field
            HStack {
                TextField("New todo...", text: $newTodoTitle)
                    .textFieldStyle(.roundedBorder)
                    .focused($isInputFocused)
                    .onSubmit(addTodo)

                Button(action: addTodo) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
                .buttonStyle(.plain)
                .disabled(newTodoTitle.isEmpty)
            }
            .padding()

            Divider()

            // Todo list
            if store.todos.isEmpty {
                ContentUnavailableView(
                    "No Todos",
                    systemImage: "checklist",
                    description: Text("Add a todo above")
                )
                .frame(maxHeight: .infinity)
            } else {
                List {
                    ForEach(store.todos) { item in
                        TodoRowView(item: item, store: store)
                    }
                    .onDelete(perform: store.delete)
                }
            }

            Divider()

            // Footer
            HStack {
                Text("\(store.pendingCount) pending")
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(store.completedCount) completed")
                    .foregroundStyle(.secondary)
            }
            .font(.caption)
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }

    private func addTodo() {
        guard !newTodoTitle.isEmpty else { return }
        store.add(title: newTodoTitle)
        newTodoTitle = ""
    }
}

struct TodoRowView: View {
    let item: TodoItem
    var store: TodoStore

    var body: some View {
        HStack {
            Button {
                store.toggle(item)
            } label: {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(item.isCompleted ? .green : .gray)
            }
            .buttonStyle(.plain)

            Text(item.title)
                .strikethrough(item.isCompleted)
                .foregroundStyle(item.isCompleted ? .secondary : .primary)

            Spacer()

            Button {
                store.delete(item)
            } label: {
                Image(systemName: "trash")
                    .foregroundStyle(.red.opacity(0.7))
            }
            .buttonStyle(.plain)
            .opacity(0.5)
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    ContentView(store: TodoStore())
}
