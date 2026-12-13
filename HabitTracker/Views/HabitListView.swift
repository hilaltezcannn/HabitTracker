
import SwiftUI

struct HabitListView: View {
    @Environment(HabitViewModel.self) private var habitVM
   @State private var showAdd = false
    var body: some View {
        NavigationStack {
            List {
          
                ForEach(habitVM.habits) { habit in
                    HStack {
                        Text(habit.emoji)
                        Text(habit.name)
                        Text("🔥\(habit.streak)")
                        Spacer()
                        Button {
                            habitVM.toggleToday(habit: habit)
                        } label: {
                            Image(systemName: habit.isCompletedToday ? "checkmark.circle.fill" : "circle")
                        }
                    }
                }
                .onDelete{habitVM.deleteHabit(at: $0)}
                
            }
            .navigationTitle("Alışkanlıklarım")
            .toolbar {
                Button {
                    showAdd = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showAdd) {
                AddHabitView()
            }
            
        }
        
        
    }
}

#Preview {
    HabitListView().environment(HabitViewModel())
}

