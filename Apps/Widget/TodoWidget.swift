import WidgetKit
import SwiftUI
import TodoCore

struct TodoEntry: TimelineEntry {
    let date: Date
    let pendingCount: Int
    let pendingTodos: [TodoItem]
}

struct TodoProvider: TimelineProvider {
    func placeholder(in context: Context) -> TodoEntry {
        TodoEntry(date: Date(), pendingCount: 3, pendingTodos: [
            TodoItem(title: "Sample todo 1"),
            TodoItem(title: "Sample todo 2"),
            TodoItem(title: "Sample todo 3")
        ])
    }

    func getSnapshot(in context: Context, completion: @escaping (TodoEntry) -> Void) {
        let store = TodoStore()
        let entry = TodoEntry(
            date: Date(),
            pendingCount: store.pendingCount,
            pendingTodos: Array(store.pendingTodos.prefix(3))
        )
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<TodoEntry>) -> Void) {
        let store = TodoStore()
        let entry = TodoEntry(
            date: Date(),
            pendingCount: store.pendingCount,
            pendingTodos: Array(store.pendingTodos.prefix(3))
        )
        let timeline = Timeline(entries: [entry], policy: .after(Date().addingTimeInterval(60 * 15)))
        completion(timeline)
    }
}

struct TodoWidgetEntryView: View {
    var entry: TodoProvider.Entry
    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .systemSmall:
            smallWidget
        case .systemMedium:
            mediumWidget
        case .systemLarge:
            largeWidget
        default:
            smallWidget
        }
    }

    var smallWidget: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: "checklist")
                Text("Todos")
                    .font(.headline)
            }

            Spacer()

            Text("\(entry.pendingCount)")
                .font(.system(size: 44, weight: .bold, design: .rounded))

            Text("pending")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }

    var mediumWidget: some View {
        HStack {
            VStack(alignment: .leading) {
                HStack {
                    Image(systemName: "checklist")
                    Text("Todos")
                        .font(.headline)
                }

                Spacer()

                Text("\(entry.pendingCount)")
                    .font(.system(size: 44, weight: .bold, design: .rounded))

                Text("pending")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Divider()

            VStack(alignment: .leading, spacing: 8) {
                ForEach(entry.pendingTodos.prefix(3)) { todo in
                    HStack {
                        Image(systemName: "circle")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(todo.title)
                            .font(.caption)
                            .lineLimit(1)
                    }
                }

                if entry.pendingTodos.isEmpty {
                    Text("All done!")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
    }

    var largeWidget: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "checklist")
                Text("Todos")
                    .font(.headline)
                Spacer()
                Text("\(entry.pendingCount) pending")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Divider()

            if entry.pendingTodos.isEmpty {
                Spacer()
                HStack {
                    Spacer()
                    VStack {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.green)
                        Text("All done!")
                            .font(.headline)
                    }
                    Spacer()
                }
                Spacer()
            } else {
                ForEach(entry.pendingTodos) { todo in
                    HStack {
                        Image(systemName: "circle")
                            .foregroundStyle(.secondary)
                        Text(todo.title)
                            .lineLimit(1)
                        Spacer()
                    }
                }
                Spacer()
            }
        }
        .padding()
    }
}

@main
struct TodoWidget: Widget {
    let kind: String = "TodoWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: TodoProvider()) { entry in
            TodoWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Todo List")
        .description("See your pending todos at a glance.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}

#Preview(as: .systemSmall) {
    TodoWidget()
} timeline: {
    TodoEntry(date: .now, pendingCount: 5, pendingTodos: [])
}

#Preview(as: .systemMedium) {
    TodoWidget()
} timeline: {
    TodoEntry(date: .now, pendingCount: 3, pendingTodos: [
        TodoItem(title: "Buy groceries"),
        TodoItem(title: "Call mom"),
        TodoItem(title: "Finish report")
    ])
}
