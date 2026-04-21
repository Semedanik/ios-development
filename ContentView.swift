import SwiftUI

/// Основной экран приложения со списком задач
struct ContentView: View {
    /// ViewModel для управления задачами
    @StateObject private var viewModel = TaskViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Список задач
                TaskListView(viewModel: viewModel)
                
                Divider() // Разделитель между списком и полем ввода
                
                // Поле ввода новой задачи
                TaskInputView(viewModel: viewModel)
            }
            .navigationTitle("Мои задачи")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

/// Представление списка задач
struct TaskListView: View {
    /// ViewModel для доступа к методам управления задачами
    @ObservedObject var viewModel: TaskViewModel
    
    var body: some View {
        if viewModel.tasks.isEmpty {
            // Сообщение, если задач нет
            VStack(spacing: 16) {
                Image(systemName: "checklist")
                    .font(.system(size: 60))
                    .foregroundColor(.gray.opacity(0.5))
                Text("Нет задач")
                    .font(.headline)
                    .foregroundColor(.gray)
                Text("Добавьте новую задачу, используя поле внизу")
                    .font(.subheadline)
                    .foregroundColor(.gray.opacity(0.7))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            .padding(.top, 80)
        } else {
            List {
                ForEach(viewModel.tasks) { task in
                    TaskRowView(task: task)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            // Переключение статуса по клику
                            viewModel.toggleTaskCompletion(task)
                        }
                }
                .onDelete(perform: viewModel.deleteTasks)
            }
            .listStyle(.insetGrouped)
        }
    }
}

/// Представление одной строки задачи в списке
struct TaskRowView: View {
    /// Модель задачи для отображения
    let task: Task
    
    var body: some View {
        HStack(spacing: 12) {
            // Иконка статуса выполнения
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .font(.title2)
                .foregroundColor(task.isCompleted ? .green : .gray)
            
            // Текст задачи
            Text(task.title)
                .font(.body)
                .strikethrough(task.isCompleted, color: .gray)
                .foregroundColor(task.isCompleted ? .gray : .primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
            
            Spacer()
            
            // Дата создания (опционально)
            Text(task.createdAt, style: .date)
                .font(.caption)
                .foregroundColor(.gray.opacity(0.7))
        }
        .padding(.vertical, 4)
    }
}

/// Представление поля ввода новой задачи
struct TaskInputView: View {
    /// ViewModel для добавления задачи
    @ObservedObject var viewModel: TaskViewModel
    
    var body: some View {
        HStack(spacing: 12) {
            // Текстовое поле для ввода
            TextField("Новая задача", text: $viewModel.newTaskTitle)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.done)
                .onSubmit {
                    viewModel.addTask()
                }
            
            // Кнопка добавления
            Button(action: {
                viewModel.addTask()
            }) {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                    .foregroundColor(.blue)
            }
            .disabled(viewModel.newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
        }
        .padding()
        .background(Color(.systemBackground))
    }
}

#Preview {
    ContentView()
}
