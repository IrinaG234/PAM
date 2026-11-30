# PAM — Laboratorul 4, varianta 3

Aplicație Flutter pentru Android, bazată pe interfața Fitness din laboratorul 3.

## Rulare

Deschide folderul proiectului în Android Studio, selectează un emulator sau un telefon Android și rulează aplicația. Din terminal:

```sh
flutter pub get
flutter run
```

Pentru verificare locală, rulează `flutter analyze` și `flutter test`. Testul principal folosește un server HTTP local și verifică ambele rute, datele deserializate și filtrarea.

## Fluxul datelor

1. `HomePage` afișează starea emisă de `FitnessCubit`, inclusiv indicatorul de încărcare și butonul de reîncercare în caz de eroare.
2. `FitnessCubit` apelează contractul `FitnessRepository` din stratul Domain. Aici sunt definite și entitățile folosite de interfață.
3. În stratul Data, `HttpFitnessRepository` lansează în paralel două cereri GET către `https://test-api-jlbn.onrender.com/lab2026/v3/`: `feed` și `feed/details`. Repository-ul verifică statusul HTTP, decodează corpul JSON și mapează câmpurile pe entitățile Domain prin `fitness_json.dart`.
4. Cubit actualizează lista și aplică opțiunile de căutare, sortare, filtrare și favorite. Cardul sălii deschide `GymPage` cu detaliile deja preluate.

Fotografiile locale fac parte din designul laboratorului 3. Datele afișate în catalog și în ecranul sălii provin din API. Butonul Reserve păstrează dialogul demonstrativ din laboratorul 3. Cerința oferă rute GET pentru feed și detalii.
