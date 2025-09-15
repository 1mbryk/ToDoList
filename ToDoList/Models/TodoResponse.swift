import Foundation

struct TodoResponse: Codable {
    var todos: [Todo]
    let total: Int
    let skip: Int
    let limit: Int
}
