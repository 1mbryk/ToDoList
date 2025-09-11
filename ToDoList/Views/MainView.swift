//
//  MainView.swift
//  ToDoList
//
//  Created by Mацвей Пажытных on 11.09.25.
//

import SwiftUI

struct MainView: View {
    @State var todos: [Todo]?
    @State var searchedTodos: [Todo]?
    @State var searchedText:String = ""
    @State var selectedTodo: Todo?
    @State var showSelectedTodo: Bool = false
    
    var header: some View {
        HStack {
            Text("Tasks")
                .foregroundStyle(.primary)
                .font(.system(size: 41))
                .bold()
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 3)
        .padding(.bottom, 8)
        .frame(height: 56)
    }
    
    var emptyView: some View {
        VStack {
            Text("There is nothing to do")
                .font(.title)
                .foregroundStyle(.secondary)
        }
    }
    
    var searchBar: some View {
        HStack (alignment: .top) {
            HStack{
                TextField(text: $searchedText) {
                        Text("Search")
                }
            }
            .padding(.horizontal, 15)
            .frame( height: 36)
            .background(
                RoundedRectangle(cornerRadius: 8.0)
                    .frame( height: 36)
                    .foregroundStyle(Color(uiColor: .darkGray))
            )
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 16)
        .frame(height: 52)
    }
    
    var footer: some View {
        HStack {
            Spacer()
                .frame(width: 68)
            Spacer()
            if searchedText.isEmpty {
                Text("\((todos ?? []).count) Tasks")
            } else {
                Text("\((searchedTodos ?? []).count) Tasks")
            }
            Spacer()
            Button(action: {}) {
                Image(systemName: "square.and.pencil")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.orange)
                    .frame(height: 28)
            }
            .frame(width: 68, height: 44)
        }
        .padding(.top, 5)
        .background(Color(uiColor: .darkGray))
    }
    
    var body: some View {
        ZStack {
            // Main Content
            VStack () {
                Spacer()
                    .frame(height: 124)
                if todos != nil && !todos!.isEmpty {
                    if let todos = (searchedText.isEmpty) ? todos : searchedTodos {
                    ScrollView {
                        ForEach(todos, id: \.self) { todo in
                            TodoPreview(todo: todo, showCompletedButton: true)
                                .contextMenu{
                                    Button(action: {}) {
                                        
                                    }
                                } preview: {
                                    TodoPreview(todo: todo, showCompletedButton: false)
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                    .frame(width: 320)
                                    .frame(maxHeight: 106)
                                    .padding()
                                    .background(Color(uiColor: .darkGray))
                                    .foregroundStyle(.white)
                                }
                                .onTapGesture {
                                    
                                }
                            Divider()
                        }
                    }
                    .padding(.horizontal, 20)

                }} else {
                    emptyView
                }
                
            }
            
            // Overlay
            VStack {
                header
                searchBar
                Spacer()
                footer
            }
        }
        .onChange(of: searchedText) {
            // Search functionality
        }
        .onAppear {
            // Initializition
        }
    }
}

#Preview {
    MainView(todos: [
        Todo(
            id: 1,
            title: "Купить молоко",
            description: "Не забыть взять 2 литра",
            completed: false,
            createdAt: Date(),
            userId: 101
        ),
        Todo(
            id: 2,
            title: "Проверить почту",
            description: "Ответить на важные письма",
            completed: true,
            createdAt: Date().addingTimeInterval(-3600), // час назад
            userId: 101
        ),
        Todo(
            id: 3,
            title: "Сделать зарядку",
            description: "10 минут растяжки",
            completed: false,
            createdAt: Date().addingTimeInterval(-86400), // день назад
            userId: 102
        ),
        Todo(
            id: 4,
            title: "Прочитать книгу",
            description: "Хотя бы 20 страниц",
            completed: false,
            createdAt: Date().addingTimeInterval(-172800), // 2 дня назад
            userId: 103
        ),
        Todo(
            id: 5,
            title: "Написать заметку",
            description: "Идея для side-проекта",
            completed: true,
            createdAt: Date().addingTimeInterval(-5400), // 1.5 часа назад
            userId: 101
        )
    ])
}
