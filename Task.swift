import Foundation

/// Модель данных для представления задачи
struct Task: Identifiable, Codable {
    /// Уникальный идентификатор задачи
    let id: UUID
    /// Текст задачи
    var title: String
    /// Статус выполнения задачи
    var isCompleted: Bool
    /// Дата создания задачи
    let createdAt: Date
    
    /// Инициализатор по умолчанию
    init(id: UUID = UUID(), title: String, isCompleted: Bool = false, createdAt: Date = Date()) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.createdAt = createdAt
    }
}
