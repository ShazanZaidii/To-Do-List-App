//
//  TaskView.swift
//  ToDoList
//
//  Created by Shazan Zaidi on 01/11/25.
//

import SwiftUI

struct TaskView: View {
//    @State var tasksTitle: [String] = []
//    @State var tasksPriority: [String] = []
    @ObservedObject var taskData: TaskData
    @State private var taskTitleByUser: String = ""
    @State private var taskPriorityByUser: String = "Normal"
    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack(alignment: .leading) {
            HStack{
                Text("Task Title").font(.system(size: 25, weight: .medium))
                Spacer()
                Image(systemName: "plus").resizable().frame(width: 20, height: 20)
            }
           
            
            TextField(" Ex. Buy milk", text: $taskTitleByUser).frame(maxWidth: .infinity).font(.system(size: 20)).background(Color.gray.opacity(0.2)).cornerRadius(2)
            
            Text("Priority").font(.system(size: 25, weight: .medium)).padding(.top)
            
            Picker("Priority", selection: $taskPriorityByUser) {
                Text("Urgent").tag("Urgent")
                Text("Normal").tag("Normal")
                Text("Optional").tag("Optional")
            }
            
            HStack{
                Spacer()
                Button(action: {
                    taskData.tasksTitle.append(String(taskTitleByUser))
                    taskData.tasksPriority.append(String(taskPriorityByUser))
                    taskData.taskStatus.append(false)
                    taskData.taskCount += 1
                               dismiss()
                            }, label: {
                                Text("Done").frame(width: 350, height: 30).foregroundColor(.white).background(Color.green).cornerRadius(5)
                            })
                Spacer()
            }.padding(.top)
            
            Spacer()
            
        }.padding(20)
        
    }
}

#Preview {
    TaskView(taskData: TaskData())
}
