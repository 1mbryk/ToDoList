import CoreData
import Foundation

extension TodoEntity {
    func toModel() -> Todo {
        return Todo(
            id: Int(id),
            title: title ?? "Task #\(id)",
            description: todoDescription ?? "",
            completed: completed,
            createdAt: createdAt ?? Date(),
            userId: Int(userId)
        )
    }
}
