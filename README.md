# 📱 Bacabaca – Flutter eBook Reader (UTS)

**A Flutter Project for Mobile Programming – Ujian Tengah Semester**

---

## 📚 Overview
**Bacabaca** is a mobile eBook Reader application developed as part of the  
*Mobile Programming* course **UTS assignment**.

This project focuses on building a **modern, elegant, and eye-friendly dark UI** using Flutter.  
The application demonstrates page navigation, widget composition, and data handling using **dummy JSON assets**, serving as a foundation for further development in the UAS phase.

---

## 🚀 Features
- Modern **dark-themed UI** (comfortable for reading, not pure black)
- Home page with:
  - Search bar (UI only)
  - Continue Reading section
  - Trending books section
- Library page with book list and category filter (dummy)
- Book detail page with complete information
- Reader page with adjustable font size
- Bottom navigation for clear page navigation
- Data loaded from local **JSON assets**

---

## 🛠️ Technologies Used
- ![Flutter](https://img.shields.io/badge/Framework-Flutter-02569B?logo=flutter)
- ![Dart](https://img.shields.io/badge/Language-Dart-blue)
- **IDE:** Android Studio  
- **Emulator:** Pixel 5 (Android API 30)

---

## 📂 Project Structure
```
bacabaca-flutter-uts/
├── android/
├── assets/
│ └── data/
│ └── books.json
├── lib/
│ ├── data/
│ │ └── book_repository.dart
│ ├── models/
│ │ └── book.dart
│ ├── screens/
│ │ ├── home_page.dart
│ │ ├── library_page.dart
│ │ ├── book_detail_page.dart
│ │ └── reader_page.dart
│ ├── widgets/
│ │ └── book_card.dart
│ └── main.dart
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md
```

---

## 📸 Application Preview
| ![Smartphone Screenshot](https://github.com/VANDRAXX/-UTS_bacabaca/blob/main/UTS_Mobile.png) |

---

## 📝 Notes
- This project uses **static dummy data (JSON)** as required for the UTS.
- No external API integration is applied at this stage.
- The application is designed to be **extended in the UAS phase** with REST API integration, search functionality, and asynchronous state handling.

---

## 👨‍🎓 Author
**Vandra**  
Mobile Programming – UTS Project  
