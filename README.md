<div>
<img src="./screenshots/0.jpeg" alt="drawing" style="width:auto;"/>

</div>

# Gnix Notes

`gnix_notes` is a lightweight and intuitive note-taking application designed specifically for the Apple Watch. Developed using SwiftUI, it provides users with a quick way to jot down thoughts, ideas, and reminders directly from their wrist.

## Key Features

- **Quick Entry**: Easily add new notes using the on-device keyboard or dictation.
- **Note List**: A clean, scrollable list of all your recorded notes.
- **Detailed View**: View individual notes in full, with easy navigation between notes using horizontal swipes.
- **Customizable Display**: Adjust the number of lines visible in the main list through the settings menu.
- **Data Persistence**: Your notes are automatically saved to the device's document directory and persist across app launches.
- **Watch-Optimized UI**: Simple and effective interface designed for the small screen of the Apple Watch.

## 📸 Screenshots

|            List Notes            |        Detail Notes        |           Credits            |            Settings            |
| :------------------------------: | :------------------------: | :--------------------------: | :----------------------------: |
| ![Onboarding](screenshots/1.png) | ![List](screenshots/2.png) | ![Detail](screenshots/3.png) | ![Settings](screenshots/4.png) |

## Technologies Used

- **SwiftUI**: For building the modern, declarative user interface.
- **AppStorage**: For managing user preferences (like list line count).
- **FileManager & JSON**: For persisting note data locally in JSON format.
- **Apple Watch SDK**: Specifically tailored for the watchOS environment.

## Project Structure

The project follows a modular structure for better maintainability:

- **Component**: Reusable UI elements like `HeaderView`.
- **Model**: Data structures, including the `Note` model.
- **View**: The main screens of the application:
  - `ContentView`: The primary note list and entry field.
  - `DetailView`: Detailed view for reading specific notes.
  - `SettingsView`: Configuration options for the app.
  - `CreditsView`: Information about the app's developer.

## Data Persistence

The app uses `JSONEncoder` and `JSONDecoder` to save and load data from a file named `notes` within the application's document directory. This ensures that user data is safe and available whenever the app is opened.

## How to Run

1. Open `gnix_notes.xcodeproj` in Xcode.
2. Select an Apple Watch Simulator or a connected Apple Watch as the target.
3. Press `Cmd + R` to build and run the application.

---

**Developed by**: Davi Gomes Florencio
