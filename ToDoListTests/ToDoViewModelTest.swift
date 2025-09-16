import Foundation
import Testing
import CoreData
@testable import ToDoList

struct ToDoViewModelTest {
    var context: NSManagedObjectContext {
        let container = NSPersistentContainer(name: "Model")
        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        container.persistentStoreDescriptions = [description]
        container.loadPersistentStores { _, error in
            precondition(error == nil, "❌ Failed to load in-memory CoreData: \(error!.localizedDescription)")
        }
        return container.viewContext
    }
    
    @Test("New Todo")
    @MainActor
    func newTodo() async throws {
        let sut = ToDoViewModel(context: context)
        sut.selectTodo(id: 0, isNewTodo: true)
        
        #expect(sut.selectedTodo != nil)
        #expect(sut.isNewTodo)
        #expect(sut.selectedTodo?.title == "")
        
    }
    
    @Test("Save new Todo")
    @MainActor
    func saveNewTodo() async throws {
        let sut = ToDoViewModel(context: context)
        sut.selectTodo(id: 0, isNewTodo: true)
        sut.saveTodo(title: "Test task", description: "Some description")

        #expect(sut.todos.count == 1)
        #expect(sut.todos.first?.title == "Test task")
        #expect(!sut.isNewTodo)
        #expect(sut.selectedTodo == nil)
    }
    
    @Test("Search Todo")
    @MainActor
    func searchTodo() async throws {
        let sut = ToDoViewModel(context: context)
        sut.todos = [
            Todo(id: 1, title: "Buy milk", description: "at store", completed: false, createdAt: Date(), userId: 0),
            Todo(id: 2, title: "Read book", description: "SwiftUI guide", completed: false, createdAt: Date(), userId: 0)
        ]

        sut.searchTodos(keyword: "milk")

        #expect(sut.searchedTodos.count == 1)
        #expect(sut.searchedTodos.first?.title == "Buy milk")
    }
    
    @Test("Select todo")
    @MainActor
    func selectTodo() async throws {
        let sut = ToDoViewModel(context: context)
        sut.todos = [
            Todo(id: 1, title: "Buy milk", description: "at store", completed: false, createdAt: Date(), userId: 0),
            Todo(id: 2, title: "Read book", description: "SwiftUI guide", completed: false, createdAt: Date(), userId: 0)
        ]
        
        sut.selectTodo(id: 1, isNewTodo: false)
        #expect(sut.selectedTodo != nil)
        #expect(sut.selectedTodo!.id == 1)
    }
    
    @Test("Empty Content")
    @MainActor
    func emptyContent() async throws {
        let sut = ToDoViewModel(context: context)
        sut.todos = []
        sut.searchedTodos = []
        
        #expect(sut.isContentEmpty())
        
        sut.todos = [
            Todo(id: 1, title: "Test", description: "Desc", completed: false, createdAt: Date(), userId: 0)
        ]
        
        #expect(!sut.isContentEmpty())
    }
    
}
