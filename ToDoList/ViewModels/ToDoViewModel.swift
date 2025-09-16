import Foundation
import SwiftUI
import CoreData

@MainActor
class ToDoViewModel: ObservableObject {
    private let context: NSManagedObjectContext
    private var todoEntities: [TodoEntity] = []
    let httpManager: HTTPManager = .init()
    @Published var todos: [Todo] = []
    @Published var searchedTodos: [Todo] = []
    @Published var isNewTodo: Bool = false
    @Published var selectedTodo: Todo?
    
    
    init(context: NSManagedObjectContext) {
        self.context = context
        loadTodosFromCoreDate()
        fetchTodos()
    }
    
    private func loadTodosFromCoreDate() {
        let request: NSFetchRequest<TodoEntity> = TodoEntity.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: true)]
        
        do {
            let entities = try context.fetch(request)
            self.todoEntities = entities
            
            self.todos = entities.map({ entity in
                entity.toModel()
            })
        } catch {
            print("❌ Error (\(#function)): Failed to fetch from Core Data")
            print(error.localizedDescription)
        }
    }
    
    private func saveTodos() {
        for entity in todoEntities {
            context.delete(entity)
        }
        
        for todo in todos {
            let entity = todo.toEntity(context: context)
        }
        
        do {
            try context.save()
            print("✅ Saved todos in background")

        } catch {
            print("❌ Error (\(#function)): Failed to save to Core Data")
            print(error.localizedDescription)
        }
    }
    
    func fetchTodos() {
        if !todos.isEmpty { return }
        Task {
            guard let data = await httpManager.sendRequset() else {
                print("❌ Error (\(#function)): Something wrong with fetching data")
                return
            }
            
            do {
                let todosResponse = try JSONDecoder().decode(TodoResponse.self, from: data)
                DispatchQueue.main.async {
                    self.todos = todosResponse.todos
                    self.saveTodos()
                }
            } catch  {
                print("❌ Error (\(#function)): Something wrong with decoding data")
                print(error.localizedDescription)
                print("data: \(String(data: data, encoding: .utf8)!)")
            }
        }
        
    }
    
    func searchTodos(keyword: String) {
        if keyword == "" {
            searchedTodos = []
        }
        var result: [Todo] = []
        for todo in todos {
            if todo.title.lowercased().contains(keyword.lowercased()) ||
                todo.description.lowercased().contains(keyword.lowercased()) {
                result.append(todo)
            }
        }
        searchedTodos = result
    }
    
    func selectTodo(id: Int, isNewTodo: Bool) {
        self.isNewTodo = isNewTodo
        if isNewTodo {
            let lastId = self.todos.last?.id ?? 0
            selectedTodo = Todo(id: lastId + 1, title: "", description: "", completed: false, createdAt: Date(), userId: 0)
        } else {
            
            selectedTodo = todos.first(where: { $0.id == id })
        }
    }
    
    func saveTodo(title: String, description: String = "") {
        if selectedTodo == nil { return }
        selectedTodo!.title = title
        selectedTodo!.description = description
        
        if isNewTodo {
            todos.append(selectedTodo!)
        } else {
            let index = todos.firstIndex(where: {$0.id == selectedTodo!.id})
            todos[index!] = selectedTodo!
        }
        selectedTodo = nil
        isNewTodo = false
        
        saveTodos()
    }
    
    func isContentEmpty() -> Bool {
        return todos.isEmpty && searchedTodos.isEmpty
    }
    
}
