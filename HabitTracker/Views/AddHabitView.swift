import SwiftUI

struct AddHabitView: View {
    @Environment(HabitViewModel.self) private var habitVM
    @Environment(\.dismiss) private var dismiss
    @State private var newEmoji = ""
    @State private var newName = ""
    @State private var showingAlert = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Yeni alışkanlık") {
                    TextField("Alışkanlık adı", text: $newName)
                    TextField("Emoji" , text: $newEmoji)
                    Button("Ekle") {
                        guard !newName.isEmpty else {
                            showingAlert = true
                           
                           return
                        }
                        habitVM.addHabit(name: newName, emoji: newEmoji)
                        newName = ""
                        newEmoji = ""
                        dismiss()
                    }
                    .alert("Lütfen alışkanlık adı yaz", isPresented: $showingAlert) {
                        Button("Tamam", role: .cancel) { }
                    }

                }
            }
        }
    }
    
}

#Preview {
 AddHabitView().environment(HabitViewModel())
}
