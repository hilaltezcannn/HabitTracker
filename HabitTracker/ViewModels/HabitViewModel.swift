import Foundation
import Observation
import SwiftUI

@Observable
final class HabitViewModel {
    private(set) var habits: [Habit] = [] {
        didSet { save() }
    }
    init() {
        load()
    }
    
    
    func addHabit(name: String, emoji: String) {
        guard !name.isEmpty else {return}
        let habit = Habit(name: name, emoji: emoji)
        habits.append(habit)
    }
    
    func deleteHabit(at offsets: IndexSet) {
        habits.remove(atOffsets: offsets)
    }
    func toggleToday(habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id}) else {return}
        
        if habits [index].isCompletedToday {
            habits[index].completedDates.removeAll {
                Calendar.current.isDateInToday($0)
            }
        } else {
            habits[index].completedDates.append(Date.now)
        }
    }
    private func save() {
        if let data = try? JSONEncoder().encode(habits) {
            UserDefaults.standard.set(data, forKey: "habits")
        }
    }
    private func load() {
        guard let data = UserDefaults.standard.data(forKey: "habits"),
              let saved = try? JSONDecoder().decode([Habit].self, from: data)
        else { return }
        habits = saved
    }
    
    
    
    
    
}
