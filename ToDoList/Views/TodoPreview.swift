import SwiftUI

struct TodoPreview: View {
    @State var todo: Todo
    var body: some View {
        VStack () {
            HStack{
                Button(action: {
                    withAnimation() {
                        todo.completed.toggle()
                    }
                }) {
                    Image(systemName: todo.completed ? "checkmark.circle.fill" : "circle")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.orange)
                        .frame(width: 25)
                }
                .padding(.trailing, 10)
                Text(todo.title)
                    .font(.title2)
                    .strikethrough(todo.completed)
                    .foregroundStyle(todo.completed ? .gray : .primary)
                Spacer()
                
            }
            HStack {
                VStack(alignment: .leading) {
                    Text(todo.description)
                        .font(.callout)
                        .strikethrough(todo.completed)
                        .foregroundStyle(todo.completed ? .gray : .primary)
                    
                    Text(todo.getForattedCreatedAt())
                        .font(.callout)
                        .foregroundStyle(.gray)
                }
                .padding(.leading, 45)
                Spacer()
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    TodoPreview(todo: Todo(id: 1, title: "Test", description: "Its just a test", completed: false, createdAt: Date(), userId: 1))
}
