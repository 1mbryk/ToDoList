import Foundation
import SwiftUI

@MainActor
class ToDoViewModel: ObservableObject {
    let httpManager: HTTPManager = .init()
    @Published var todos: [Todo] = []
    @Published var searchedTodos: [Todo] = []
    @Published var isNewTodo: Bool = false
    @Published var selectedTodo: Todo?
    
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
    }
    
    func isContentEmpty() -> Bool {
        return todos.isEmpty && searchedTodos.isEmpty
    }
    
}
