//
//  AddTasks.swift
//  ToDoList
//
//  Created by Shazan Zaidi on 01/11/25.
//

import Foundation

class TaskData: ObservableObject {
    @Published var taskCount: Int = 0
    @Published var incomplete: Bool = true
    @Published var tasksTitle: [String] = []
    @Published var tasksPriority: [String] = []
    @Published var taskStatus: [Bool] = []
    
    //Suggested to use @published
}
//Sample Data to test:
//"Buy Coffee", "Assignments", "Go for a walk"
//"Urgent", "Normal", "Optional"
//true, false, true
