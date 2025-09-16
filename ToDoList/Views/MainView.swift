//
//  MainView.swift
//  ToDoList
//
//  Created by Mацвей Пажытных on 11.09.25.
//

import SwiftUI

struct MainView: View {
    @ObservedObject var vm: ToDoViewModel
    
    @State var searchedText:String = ""
    @State var isNavigationPresent: Bool = false
    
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
                if !searchedText.isEmpty {
                    Button(action: {searchedText = ""}) {
                        Image(systemName: "multiply.circle.fill")
                            .scaledToFit()
                            .foregroundStyle(.gray)
                        
                    }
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
            Text("\((searchedText.isEmpty ? vm.todos : vm.searchedTodos).count) Tasks")
            Spacer()
            Button(action: {
                vm.selectTodo(id: 0, isNewTodo: true)
                self.isNavigationPresent.toggle()
            }) {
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
                if vm.isContentEmpty() {
                    emptyView
                } else {
                    ScrollView {
                        ForEach(searchedText.isEmpty ? vm.todos : vm.searchedTodos, id: \.self) { todo in
                            TodoPreview(todo: todo, showCompletedButton: true)
                                .contextMenu{
                                    Button(action: {
                                        vm.selectTodo(id: todo.id, isNewTodo: false)
                                        isNavigationPresent.toggle()
                                    }) {
                                        Text("Edit")
                                        Image(systemName: "square.and.pencil")
                                    }
                                    Button(action: {}) {
                                        Text("Share")
                                        Image(systemName: "square.and.arrow.up")
                                    }
                                    Button(role: .destructive, action: {}) {
                                        Text("Delete")
                                        Image(systemName: "trash")
                                    }
                                } preview: {
                                    TodoPreview(todo: todo, showCompletedButton: false)
                                        .frame(width: 320)
                                        .frame(maxHeight: 106)
                                        .padding()
                                }
                                .onTapGesture {
                                    vm.selectTodo(id: todo.id, isNewTodo: false)
                                    isNavigationPresent.toggle()
                                }
                            Divider()
                        }
                    }
                    .padding(.horizontal, 20)
                }
                Spacer()
                    .frame(height: 49)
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
            vm.searchTodos(keyword: searchedText)
        }
        .onAppear {
            // Initializition
//            vm.fetchTodos()
        }
        .navigationDestination(isPresented: $isNavigationPresent, destination: {TodoView(vm: vm )})
    }
}

import CoreData
#Preview {
    MainView(vm: ToDoViewModel(context: PersistenceController.shared.container.viewContext))
}
