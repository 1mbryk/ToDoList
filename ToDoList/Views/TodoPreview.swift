import SwiftUI

struct TodoPreview: View {
    @State var todo: Todo
    @State var showCompletedButton: Bool = true
    var body: some View {
        VStack () {
            HStack{
                if showCompletedButton {
                    Button(action: {
                        withAnimation() {
                            todo.completed.toggle()
                        }
                    }) {
                        Image(systemName: todo.completed ? "checkmark.circle.fill" : "circle")
                            .resizable()
                            .scaledToFit()
                            .foregroundStyle(.orange)
                            .frame(width: 24, height: 48)
                    }
                }
                Text(todo.title)
                    .font(.system(size:22))
                    .strikethrough(todo.completed)
                    .foregroundStyle(todo.completed ? .secondary : .primary)
                Spacer()
                
            }
            HStack {
                VStack(alignment: .leading) {
                    Text(todo.description)
                        .font(.system(size:16))
                        .strikethrough(todo.completed)
                        .foregroundStyle(todo.completed ? .secondary : .primary)
                        .padding(.bottom, 5)
                    
                    Text(todo.getForattedCreatedAt())
                        .font(.system(size:16))
                        .foregroundStyle(.secondary)
                }
                .padding(.leading, showCompletedButton ? 34 : 0)
                Spacer()
            }
        }
    }
}

#Preview {
    TodoPreview(todo: Todo(id: 1, title: "Test", description: "Its just a test", completed: false, createdAt: Date(), userId: 1))
}
