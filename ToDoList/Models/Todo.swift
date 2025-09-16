import Foundation
import CoreData

struct Todo: Codable, Hashable {
    let id: Int
    var title: String
    var description: String
    var completed: Bool
    let createdAt: Date
    let userId: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description = "todo"
        case completed
        case createdAt = "created_at"
        case userId
    }
    
    init() {
        self.id = 0
        self.title = ""
        self.description = ""
        self.completed = false
        self.createdAt = Date()
        self.userId = 0
    }
    
    init(id: Int, title: String, description: String, completed: Bool, createdAt: Date, userId: Int) {
        self.id = id
        self.title = title
        self.description = description
        self.completed = completed
        self.createdAt = createdAt
        self.userId = userId
    }
    
    func getForattedCreatedAt() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/YY"
        return dateFormatter.string(from: createdAt)
    }
    
    func toEntity(context: NSManagedObjectContext) -> TodoEntity {
        let entity = TodoEntity(context: context)
        entity.id = Int64(id)
        entity.title = title
        entity.todoDescription = description
        entity.completed = completed
        entity.createdAt = createdAt
        entity.userId = Int64(userId)
        return entity
        
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.title = (try? container.decode(String.self, forKey: .title)) ?? "Task #\(id)"
        self.description = try container.decode(String.self, forKey: .description)
        self.completed = try container.decode(Bool.self, forKey: .completed)
        self.createdAt = (try? container.decode(Date.self, forKey: .createdAt)) ?? Date()
        self.userId = try container.decode(Int.self, forKey: .userId)
    }
}
