# 💰 Tracker Cheltuieli (Flutter App)

Aplicație mobilă de tip **Expense Tracker** realizată în Flutter, care permite gestionarea cheltuielilor zilnice, săptămânale și lunare, cu salvare locală și vizualizare grafică.

---

## 🚀 Funcționalități

- ➕ Adăugare cheltuieli (descriere, sumă, categorie)
- 🗂️ Organizare pe categorii:
  - Mâncare 🍽️
  - Transport 🚗
  - Utilități 🏠
  - Altele 📦
- 📊 Grafic săptămânal pe zile (L - D)
- 📅 Vizualizare lunară cu navigare între luni
- 💾 Salvare locală cu `shared_preferences`
- 🗑️ Ștergere cheltuieli
- 📈 Totaluri automate (săptămânal / lunar)
- 🎨 UI modern cu Flutter Material Design

---

## 🧠 Tehnologii folosite

- Flutter
- Dart
- Shared Preferences (stocare locală)
- Material Design
- Stateful Widgets + setState

---

## 📱 Screenshots

<img width="1080" height="2400" alt="Screenshot_20260517_033425" src="https://github.com/user-attachments/assets/13d0f118-6363-4fdf-be3a-7b01f86b2b3c" />
<img width="1080" height="2400" alt="Screenshot_20260517_033641" src="https://github.com/user-attachments/assets/5e96974d-1a64-4b40-b535-0c18b74e3b9b" />
<img width="1080" height="2400" alt="Screenshot_20260517_033628" src="https://github.com/user-attachments/assets/5f3f5567-99e6-4ad7-b2f7-37e25f55ec9d" />
<img width="1080" height="2400" alt="Screenshot_20260517_033602" src="https://github.com/user-attachments/assets/32d5f860-cbd5-4336-829a-5656fac93133" />
<img width="1080" height="2400" alt="Screenshot_20260517_033531" src="https://github.com/user-attachments/assets/1442cf39-b128-4639-b504-dfc7cdb8ff68" />
<img width="1080" height="2400" alt="Screenshot_20260517_033518" src="https://github.com/user-attachments/assets/7f8c0c13-27f8-4be4-83cf-cc60255c3e56" />
<img width="1080" height="2400" alt="Screenshot_20260517_033500" src="https://github.com/user-attachments/assets/a1018853-a62e-483e-a3fa-24cf7b46e52a" />


Ex:
- Home screen
- Weekly chart
- Monthly view
- Add expense screen

---

## 📂 Structură proiect
lib/
├── main.dart
├── models/
│ └── cheltuiala.dart
├── screens/
│ ├── home_screen.dart
│ └── add_screen.dart
├── widgets/
│ └── cheltuiala_card.dart

---

## ▶️ Rulare proiect

```bash
flutter pub get
flutter run

👨‍🎓 Autor : Gongeanu Rafael

Proiect realizat pentru disciplina **Dezvoltarea Aplicațiilor Mobile (DAM)**  
în cadrul facultății, având ca obiectiv evaluarea finală.

Aplicația implementează concepte esențiale din Flutter:
- managementul stării aplicației
- navigare între ecrane
- lucrul cu liste dinamice
- persistență locală a datelor
- structurare modulară a codului

