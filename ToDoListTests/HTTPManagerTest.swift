import Foundation
import Testing
@testable import ToDoList

class HTTPManagerTest {
    @Test("SendDataRequest test")
    func sendDataRequest() async throws {
        let expectedData = try! JSONEncoder().encode(TodoResponse(todos: [
            Todo(id: 1, title: "Title", description: "Description", completed: false, createdAt: Date(timeIntervalSince1970: 0), userId: 1)
        ], total: 1, skip: 0, limit: 30))
        MockURLProtocol.testData = expectedData
        
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: config)
        
        let manager = HTTPManager(session: session)
        let data = await manager.sendRequset()
        
        #expect(expectedData == data)
    }
}
