import SwiftUI

struct TodoView: View {
    @ObservedObject var vm: ToDoViewModel
    @State var todoTitle: String = ""
    @State var todoDescription: String = ""
    var body: some View {
        if let todo = vm.selectedTodo {
            VStack(alignment: .leading) {
                TextField("Title", text: $todoTitle, axis: .vertical)
                    .multilineTextAlignment(.leading)
                    .font(.system(size: 41))
                    .bold()
                    .foregroundStyle(.primary)
                
                Text(todo.getForattedCreatedAt())
                    .font(.system(size: 16))
                    .foregroundStyle(.secondary)
                
                TextField("Description", text: $todoDescription, axis: .vertical)
                    .multilineTextAlignment(.leading)
                    .font(.system(size: 22))
                    .foregroundStyle(.primary)
                Spacer()
            }
            .padding(.horizontal, 20)
            .onAppear {
                todoTitle = todo.title
                todoDescription = todo.description
            }
            .onDisappear {
                vm.saveTodo(title: todoTitle, description: todoDescription)
            }
        }
    }
}

private struct TodoViewPreview: View {
    @StateObject var vm: ToDoViewModel = .init(context: PersistenceController.shared.container.viewContext)
    var body: some View {
        TodoView(vm: vm)
    }
}

#Preview {
    TodoViewPreview()
}
