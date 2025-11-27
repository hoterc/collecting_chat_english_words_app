# English Chat Words Collector

![UI Preview](assets/ui_preview.png)

> **Important:** Before running the app, make sure to check the file `lib/service/twitch_configuration.dart` and follow the instructions there. This step is required to set up your Twitch credentials; otherwise, the app won't work.

> Flutter 3.10+, Dart 3.0+

**English is not my first language**, and whenever I chat or write in English, I sometimes make grammar or word choice mistakes. While this is perfectly fine, I wanted a way to **focus on the most commonly used words in chatting** so I can practice them and improve my writing skills.

This project is a **Flutter app** that connects to Twitch chats, collects the most used English words, and allows you to practice them in a focused way. It's designed for people who want to **improve their English for casual conversation and chat environments**.

Moreover, the collected words can serve as the foundation for a **future app** focused on **practicing the most common English words used in chats**.

> **Tested only on:** Linux


---

## 🌟 Purpose

The purpose of this app is to help users:

* Collect the **most frequently used English words in Twitch chat**.
* Track which words are being used more often.
* Practice and learn **chat-specific vocabulary**.
* Reduce mistakes and increase confidence when chatting in English.

This is perfect for anyone looking to **learn English through real-world usage**, especially casual and conversational words. The ultimate goal is to build a **practice app on top of this dataset** to make learning more interactive and targeted.

---

## 🛠 How It Works

1. **Configure Twitch authentication:**
   Before running the app, check `lib/service/twitch_configuration.dart` and follow the instructions to set up your Twitch credentials.

2. **Connect to Twitch channels:**
   Add one or more Twitch channels you want to collect words from.

3. **Start collecting words:**
   The app connects to the Twitch chat using **WebSocket** and listens for messages.

4. **Filter real English words:**
   Each word collected from chat is checked against the **English words database** in `lib/data/words.dart` (contains 400k+ English words). Only valid English words are added to your collection, filtering out names, random strings, or non-English words.

5. **Manage your collection:**

   * Words are saved locally using **SharedPreferences**, so your collection is not lost when you close the app.
   * View all English words seen in chat.
   * View only the words you’ve “collected” for practice.
   * Copy collected words as a **Dart map** for further use or analysis.
   * Clear words or channels when needed.

6. **Practice:**
   Focus on the most frequently used words in your collected list to **improve your English for chatting**. These words can later be used to **build a dedicated practice app**.

---

## 🔥 Key Features

* **Real-time Twitch chat collection** via WebSocket.
* **Multi-channel support**: Add multiple channels at once.
* **Persistent local storage**: Collected words are stored using SharedPreferences so they won’t be lost on app restart.
* **Word frequency tracking**: See which words are used most.
* **Copy collected words**: Export as Dart map for other projects or practice.
* **Clean and responsive UI** built with Flutter and Sizer.
* **Reusability and modular design**: Widgets and dialogs are cleanly separated.
* **Foundation for a practice app**: Collected words can be used for learning-focused applications.

---

## 🖥 Technology Stack

* **Flutter**: Cross-platform mobile app development.
* **Riverpod**: State management for word collection and channels.
* **WebSocket**: Real-time Twitch chat connection.
* **Twitch API**: Collect chat messages.
* **SharedPreferences**: Local storage for persistent word collection.
* **Dart & Flutter packages**: Clipboard, Sizer, etc.

---

## 📂 Project Structure

```
lib/
 ├─ data/                   # English words database (400k+ words)
 │   └─ words.dart
 ├─ dialogs/                 # Reusable dialogs
 │   ├─ add_channel_dialog.dart
 │   └─ confirm_dialog.dart
 ├─ widgets/                 # Word lists, channel list, buttons
 │   ├─ channel_list_widget.dart
 │   └─ word_list_widget.dart
 ├─ riverpods/               # State management providers
 │   ├─ channels_notifier.dart
 │   ├─ collected_words_notifier.dart
 │   └─ english_words_notifier.dart
 ├─ service/                 # Twitch WebSocket connection
 │   ├─ websockt_connection.dart
 │   └─ twitch_configuration.dart  # <-- Set your OAuth token & username here
 └─ pages/
     └─ home_page.dart       # Main UI
```

---

## 🚀 Why This Project is Unique

* Focuses **only on chat-specific English words**, which is often missing in traditional learning apps.
* Real-time collection ensures your **learning is based on actual usage**, not textbooks.
* Modular and reusable design allows others to **build on top of it**, including creating a practice app for collected words.

---

## 📌 How to Use

1. Clone the repository:

   ```bash
   git clone https://github.com/hoterc/collecting_chat_english_words_app.git
   ```
2. Open in your favorite Flutter IDE (VSCode, Android Studio).
3. Run `flutter pub get` to install dependencies.
4. **Check `lib/service/twitch_configuration.dart` and set your Twitch OAuth token and username.**
5. Run the app on an Android/iOS emulator or device.
6. Add Twitch channels and start collecting words!

---

## ✨ Future Improvements

* Add **search and filter** for words.
* Add **practice quizzes** for the collected words.
* Add **statistics and analytics**: word usage trends over time.
* Option to **save your collection online** for cross-device use.
* Build a **practice app** using the collected words to help users improve their chat English efficiently.

---

## 📌 Contributing

Contributions are welcome!
If you want to help, you can:

* Suggest new features
* Improve UI/UX
* Fix bugs or add optimizations

---

## 📄 License

This project is **open-source** and free to use.

---
