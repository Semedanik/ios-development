import Foundation

/// ViewModel для управления задачами в соответствии с архитектурой MVVM
@MainActor
class TaskViewModel: ObservableObject {
    /// Ключ для хранения данных в UserDefaults
    private let saveKey = "savedTasks"
    
    /// Опубликованный массив задач для обновления UI
    @Published var tasks: [Task] = []
    
    /// Поле для ввода новой задачи
    @Published var newTaskTitle: String = ""
    
    /// Инициализатор, загружающий сохраненные задачи
    init() {
        loadTasks()
    }
    
    /// Добавление новой задачи
    func addTask() {
        // Проверяем, что текст не пустой
        guard !newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        let task = Task(title: newTaskTitle.trimmingCharacters(in: .whitespaces))
        tasks.append(task)
        newTaskTitle = "" // Очищаем поле ввода
        saveTasks()
    }
    
    /// Переключение статуса выполнения задачи
    func toggleTaskCompletion(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].isCompleted.toggle()
            saveTasks()
        }
    }
    
    /// Удаление задачи
    func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
        saveTasks()
    }
    
    /// Удаление задачи по индексам (для swipe-to-delete)
    func deleteTasks(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
        saveTasks()
    }
    
    /// Сохранение задач в UserDefaults
    private func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    /// Загрузка задач из UserDefaults
    private func loadTasks() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Task].self, from: data) {
            tasks = decoded
        }
    }
}
