# HabitTracker 🔥

I built a habit tracker app. You can add a habit, mark it as done, delete it and see your streak.

## Screenshots

| Habit List | Add Habit | Delete Habit |
| :---: | :---: | :---: |
| <img src="Screenshots/list.png" width="250"> | <img src="Screenshots/add.png" width="250"> | <img src="Screenshots/delete.png" width="250"> |

## Features

- ➕ **Add habits**: give each habit a name and an emoji in a separate sheet
- ✅ **Mark as done**: tap the circle to complete a habit for today
- 🔥 **Streak counter**: see how many days in a row you completed each habit
- 🗑️ **Delete habits**: swipe left to remove a habit
- ⚠️ **Empty name alert**: the app warns you if the habit name is empty
- 💾 **Saved automatically**: your habits stay after you close the app

## Tech Stack

- **SwiftUI** with the **MVVM** pattern and `@Observable`
- **Codable** and **UserDefaults** for saving data
- **Computed properties** for today's status and the streak
- `.sheet`, `.alert` and `.toolbar` for navigation and user feedback
- **Swift Testing** for unit tests of the streak calculation

## Getting Started

1. Clone the repository
2. Open `HabitTracker.xcodeproj` in Xcode
3. Run the app on a simulator or device (`⌘R`)
