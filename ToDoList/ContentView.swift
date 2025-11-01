//
//  ContentView.swift
//  ToDoList
//
//  Created by Shazan Zaidi on 01/11/25.
//
import SwiftUI

struct ContentView: View {
    @StateObject private var taskData = TaskData()
    @State private var showSheet: Bool = false
    @State private var incomplete: Bool = true
    @State private var completed: Bool = false
    
    var body: some View {
        
        VStack {
            NavigationStack {
                List {
                    if !taskData.tasksTitle.isEmpty {
                        ForEach(0..<taskData.tasksTitle.count, id: \.self) { index in
                            
                            HStack{
                                if taskData.taskStatus[index] == false{
                                            Image(systemName: "circle").onTapGesture {
                                                taskData.taskStatus[index].toggle()
                                            }
                                        }
                                else if taskData.taskStatus[index] == true{
                                        Image(systemName: "checkmark.circle").onTapGesture {
                                            taskData.taskStatus[index].toggle()
                                    }
                                }
                                Text(taskData.tasksTitle[index])
                                Spacer()
                                if(taskData.tasksPriority[index] == "Urgent"){
                                    Text(taskData.tasksPriority[index]).font(.system(size: 16, weight: .bold)).foregroundStyle(Color.red).frame(width: 85, height: 25).background(Color.red.opacity(0.2)).cornerRadius(10)
                                }
                                else if(taskData.tasksPriority[index] == "Normal"){
                                    Text(taskData.tasksPriority[index]).font(.system(size: 16, weight: .bold)).foregroundStyle(Color.blue).frame(width: 85, height: 25).background(Color.blue.opacity(0.2)).cornerRadius(10)
                                    
                                }
                                else{
                                    Text(taskData.tasksPriority[index]).font(.system(size: 16, weight: .bold)).foregroundStyle(Color.green).frame(width: 85, height: 25).background(Color.green.opacity(0.2)).cornerRadius(10)
                                }
                            }
                            
                            
                        }.onDelete(perform: delete)
                        
                    } else {
                        Text("Try Adding Some Tasks")
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Text("Tasks")
                            .font(.system(size: 37, weight: .bold))
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            showSheet.toggle()
                        }, label: {
                            Image(systemName: "plus")
                                .foregroundStyle(.black)
                        })
                    }
                }
            }
            .sheet(isPresented: $showSheet) {
                TaskView(taskData: taskData)  // passing existing data model here
            }
        }
        
    }
    private func delete(at offsets: IndexSet) {
        taskData.tasksTitle.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
