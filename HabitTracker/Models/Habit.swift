import Foundation


struct Habit: Identifiable, Codable {
    var id = UUID()
    let name: String
    let emoji: String
    var completedDates: [Date] = []
    
    var isCompletedToday: Bool {
        completedDates.contains {Calendar.current.isDateInToday($0)}
    }
    
    var streak: Int {
        var count = 0
        var day = isCompletedToday ? Date.now : Calendar.current.date(byAdding: .day, value: -1, to: .now)!
        while completedDates.contains(where: {
            Calendar.current.isDate($0, inSameDayAs: day) }) {
            count += 1
            day = Calendar.current.date(byAdding: .day, value: -1, to: day)!
        }
        return count
    }
    
}
