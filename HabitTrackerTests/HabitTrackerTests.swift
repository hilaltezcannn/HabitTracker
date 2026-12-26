import Testing
import Foundation
@testable import HabitTracker

@MainActor
struct HabitTrackerTests {

    @Test func newHabitHasZeroStreak() {
        let habit = Habit(name: "Su iç", emoji: "💧")
        #expect(habit.streak == 0)
    }
        @Test func completedTodayGivesOne() {
            var habit = Habit(name: "Su iç", emoji: "💧")
            habit.completedDates = [Date.now]
            #expect(habit.streak == 1)
        }
    func daysAgo(_ number: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: -number, to: .now)!
    }
    @Test func threeDayInARow() {
        var habit = Habit(name: "Su iç", emoji: "💧")
        habit.completedDates = [daysAgo(0), daysAgo(1), daysAgo(2)]
        #expect(habit.streak == 3)
    }
    @Test func missedDayBreakStreak() {
        var habit = Habit(name: "Su iç", emoji: "💧")
        habit.completedDates = [daysAgo(0), daysAgo(2)]
        #expect(habit.streak == 1)
    }
    @Test func yesterdayStillCounts() {
        var habit = Habit(name: "Su iç", emoji: "💧")
        habit.completedDates = [daysAgo(1)]
        #expect(habit.streak == 1)
    }
    
    
    }
    
    
    

