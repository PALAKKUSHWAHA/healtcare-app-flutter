# 🏗️ HOW THE TELEHEALTH PLATFORM PROJECT WORKS

## Complete Architecture & Workflow Explanation

---

## 📱 PROJECT OVERVIEW

The **Telehealth Platform** is a Flutter mobile application that connects patients with healthcare practitioners (doctors, specialists, etc.). It's built using **MVVM (Model-View-ViewModel)** architecture pattern with **Provider** for state management.

### Core Purpose:
- Allow users to browse healthcare practitioners
- View detailed practitioner profiles
- Book appointments
- Manage medical records
- Shop for medicines (e-shop integration)
- Book lab tests

---

## 🏗️ ARCHITECTURE PATTERN: MVVM

The app follows **Model-View-ViewModel** (MVVM) pattern:

```
┌─────────────────────────────────────────────────────┐
│                  PRESENTATION LAYER (UI)            │
│  (Pages: SplashPage, HomePage, DetailPage, etc.)    │
└─────────────────┬───────────────────────────────────┘
                  │ Observes & Updates
                  │
┌─────────────────▼───────────────────────────────────┐
│            VIEWMODEL LAYER (Business Logic)          │
│  (PractitionerViewModel, AuthViewModel, etc.)        │
└─────────────────┬───────────────────────────────────┘
                  │ Manages Data
                  │
┌─────────────────▼───────────────────────────────────┐
│              MODEL LAYER (Data)                      │
│  (PractitionerModel, AppointmentModel, etc.)         │
└─────────────────────────────────────────────────────┘
```

---

## 🚀 APPLICATION STARTUP FLOW

### Step 1: Entry Point - `main.dart`

```dart
void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => PractitionerViewModel()),
      ChangeNotifierProvider(create: (_) => AuthViewModel()),
      ChangeNotifierProvider(create: (_) => ServiceViewModel()),
      ChangeNotifierProvider(create: (_) => AppointmentViewModel()),
      ChangeNotifierProvider(create: (_) => LabTestViewModel()),
      ChangeNotifierProvider(create: (_) => EShopViewModel()),
      ChangeNotifierProvider(create: (_) => PatientAppointmentViewModel()),
    ],
    child: TelehealthApp(),
  ));
}
```

**What Happens:**
1. **MultiProvider** sets up state management providers
2. Each provider manages a different feature area
3. **TelehealthApp** is wrapped with these providers
4. All UI pages can access any provider

### Step 2: App Initialization - `TelehealthApp` Class

```dart
class TelehealthApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Telehealth Platform',
      theme: AppTheme.lightTheme,
      routes: Routes.getRoute(),
      onGenerateRoute: (settings) => Routes.onGenerateRoute(settings),
      debugShowCheckedModeBanner: false,
      initialRoute: "SplashPage",
    );
  }
}
```

**Configuration:**
- **title**: App name shown on the device
- **theme**: Light theme styling
- **routes**: Named routes for navigation
- **initialRoute**: First screen shown (SplashPage)

---

## 🗺️ NAVIGATION SYSTEM - `route.dart`

The app uses **named route navigation** with custom animations:

```dart
class Routes {
  static Map<String, WidgetBuilder> getRoute() {
    return <String, WidgetBuilder>{
      '/': (_) => SplashPage(),
      '/HomePage': (_) => DoctorConsultantPage(),
    };
  }

  static Route onGenerateRoute(RouteSettings settings) {
    final List<String> pathElements = settings.name.split('/');
    
    switch (pathElements[1]) {
      case "DetailPage":
        return CustomRoute<bool>(
            builder: (BuildContext context) => DetailPage(
                  doctor: settings.arguments,  // Pass practitioner data
                ));
    }
  }
}
```

**Navigation Flow:**
```
SplashPage (Start)
    ↓
HomePage (Main)
    ↓
DetailPage (Practitioner Details - with custom animation)
```

**Features:**
- Static routes for common pages
- Dynamic routes for pages with arguments
- Custom animations via `CustomRoute`

---

## 📱 SCREEN FLOW: USER JOURNEY

### 1️⃣ SPLASH SCREEN

**File:** `lib/src/pages/splash_page.dart`

**Purpose:** Initial loading screen with branding

```dart
void loadUserProfile() async {
  SharedPreferences userProfile = await SharedPreferences.getInstance();
  setState(() {
    userId = userProfile.getString('id');
    accountType = userProfile.getString('userType');
  });
  
  Future.delayed(Duration(seconds: 2)).then((_) {
    if (userId != null) {
      // User logged in - show dashboard
      if (accountType == 'Patient') {
        Navigator.pushReplacement(context, 
          MaterialPageRoute(builder: (_) => DashboardScreen()));
      } else {
        Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => DoctorDashboardScreen()));
      }
    } else {
      // Not logged in - show login
      Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (_) => LoginPage()));
    }
  });
}
```

**Flow:**
1. Display splash screen for 2 seconds
2. Check if user is logged in (SharedPreferences)
3. Route to appropriate screen:
   - Patient → Dashboard
   - Doctor → Doctor Dashboard
   - Not logged in → Login Page

### 2️⃣ HOME PAGE / MAIN DASHBOARD

**File:** `lib/src/pages/home_page_refactored.dart`

**Purpose:** Display available practitioners and services

**Key Components:**

#### A. Header Section
```dart
Text("Welcome,", style: TextStyles.title.subTitleColor),
Text("John Anderson", style: TextStyles.h1Style),
```

#### B. Search Bar
```dart
TextField(
  hintText: "Find a practitioner",
  suffixIcon: Icon(Icons.search, color: LightColor.purple)
)
```

#### C. Medical Specialties (Category Cards)
```
┌──────────────────────────────────────┐
│ Pharmaceutical Services (250+)        │
│ Infectious Disease (450 Specialists)  │
│ Cardiologists (380+ Specialists)      │
│ Dermatology Services (260+ Specialists)│
│ Surgical Specialists (420+)           │
└──────────────────────────────────────┘
```

#### D. Top Rated Practitioners List
```dart
List<PractitionerModel> practitionerList;

@override
void initState() {
  // Convert raw data to model objects
  practitionerList = practitionerDataList
    .map((x) => PractitionerModel.fromJson(x))
    .toList();
  super.initState();
}
```

**Data Flow in HomePage:**
```
practitionerDataList (JSON-like data)
    ↓ (Convert via fromJson)
PractitionerModel objects
    ↓ (Display in ListView)
Practitioner Cards shown to user
    ↓ (User taps card)
Navigate to DetailPage with selected practitioner
```

### 3️⃣ DETAIL PAGE

**File:** `lib/src/pages/detail_page.dart`

**Purpose:** Show complete practitioner profile

**Shows:**
- Practitioner photo/image
- Full name & specialty
- Ratings and reviews
- Qualifications
- Professional summary
- Available time slots
- Consultation fee
- Book appointment button

---

## 📊 DATA MODEL STRUCTURE

### PractitionerModel (Core Data Structure)

**File:** `lib/src/model/practitioner_model.dart`

```dart
class PractitionerModel {
  String fullName;                    // "Dr. Robert Mitchell"
  String specialty;                   // "Cardiovascular Surgery"
  String professionalSummary;         // Detailed background
  double clientRating;                // 4.7 (out of 5)
  double positiveReviewPercentage;    // 87.5
  double overallPerformanceScore;     // 95.2
  double clientSatisfactionRate;      // 91.4
  bool isLiked;                       // true/false (favorite)
  String profilePicture;              // "assets/doctor.png"
  String qualification;               // "MD, Board Certified"
  String practiceLocation;            // "New York City"
  String consultationFee;             // "150" dollars
}
```

**Key Methods:**

```dart
// Create from JSON (used when loading data)
factory PractitionerModel.fromJson(Map<String, dynamic> json) => ...

// Convert to JSON (used when sending to API)
Map<String, dynamic> toJson() => ...

// Create a copy with updated fields
PractitionerModel copyWith({...}) => ...
```

**Usage Example:**
```dart
// From JSON data
var practitioner = PractitionerModel.fromJson({
  "fullName": "Dr. Robert Mitchell",
  "specialty": "Cardiovascular Surgery",
  "clientRating": 4.7,
  ...
});

// Access data
print(practitioner.fullName);      // Dr. Robert Mitchell
print(practitioner.specialty);     // Cardiovascular Surgery
print(practitioner.clientRating);  // 4.7
```

---

## 📋 SAMPLE DATA - `practitioners_data.dart`

The app includes **16 unique practitioners**:

```dart
final practitionerDataList = [
  {
    "fullName": "Dr. Robert Mitchell",
    "specialty": "Cardiovascular Surgery",
    "clientRating": 4.7,
    "positiveReviewPercentage": 87.5,
    "overallPerformanceScore": 95.2,
    "clientSatisfactionRate": 91.4,
    "isLiked": true,
    "profilePicture": "assets/doctor.png",
    "qualification": "MD, Board Certified",
    "professionalSummary": "Experienced cardiovascular specialist...",
    "practiceLocation": "New York City",
    "consultationFee": "150"
  },
  {
    "fullName": "Dr. Sarah Richardson",
    "specialty": "Neurology & Brain Health",
    ...
  },
  // ... 14 more practitioners
];
```

---

## 🧠 VIEWMODEL LAYER - STATE MANAGEMENT

### PractitionerViewModel

**File:** `lib/src/viewModel/doctor_view_model.dart`

**Purpose:** Handle practitioner-related business logic

```dart
class PractitionerViewModel extends ChangeNotifier {
  
  // Fetch all practitioners from API
  Future<List<Doctor>> getAllPractitioners(
    String pracName,
    String latitude,
    String longitude,
    String specialization,
    String rating,
    String yearsOfExperience
  ) async {
    final response = await http.get(
      '${url.BASE_URL}getPractitioners?PracName=$pracName...'
    );
    
    if (response.statusCode == 200) {
      List<Doctor> practitioners;
      Iterable list = json.decode(response.body);
      practitioners = list.map((model) => Doctor.fromJson(model)).toList();
      notifyListeners();  // Update UI
      return practitioners;
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }
  
  // Get available appointment slots for practitioner
  Future<List<Available>> getAvailableSlots(String practitionerID) async {
    final response = await http.get(
      '${url.BASE_URL}getAvailableSlots?PracId=$practitionerID'
    );
    
    if (response.statusCode == 200) {
      List<Available> availableSlots;
      Iterable list = json.decode(response.body);
      availableSlots = list.map((model) => Available.fromJson(model)).toList();
      notifyListeners();  // Update UI
      return availableSlots;
    } else {
      throw Exception('Exception: ${response.statusCode}');
    }
  }
}
```

**What it Does:**
1. **Fetches data from API** (or uses local data in current version)
2. **Parses JSON responses** into model objects
3. **Notifies listeners** when data changes
4. **Handles errors** gracefully

### How ViewModel is Used in Pages:

```dart
// In HomePage or DetailPage
PractitionerViewModel viewModel = 
  Provider.of<PractitionerViewModel>(context);

// Call method to get practitioners
List<Doctor> practitioners = await viewModel.getAllPractitioners(
  "heart",      // Search by name
  "40.7128",    // Latitude
  "-74.0060",   // Longitude
  "Cardiology", // Specialization
  "4.5",        // Rating filter
  "10"          // Years of experience
);
```

---

## 🎨 THEMING SYSTEM

**File:** `lib/src/theme/theme.dart`

**Purpose:** Centralized styling and colors

```dart
class AppTheme {
  static ThemeData lightTheme = ThemeData.light().copyWith(
    backgroundColor: LightColor.background,
    primaryColor: LightColor.purple,
    cardTheme: CardTheme(color: LightColor.background),
    iconTheme: IconThemeData(color: LightColor.iconColor),
    bottomAppBarColor: LightColor.background,
    dividerColor: LightColor.grey,
  );
}
```

**Colors Used:**
- **Purple**: Primary accent color
- **White**: Background
- **Grey**: Secondary text and borders
- **Light colors**: Card backgrounds

---

## 🔄 DATA FLOW DIAGRAM

```
┌─────────────────────────────────────────────────────────┐
│                  USER INTERACTION (UI)                  │
│  SplashPage → HomePage → DetailPage → BookingPage       │
└────────────┬────────────────────────────────────────────┘
             │
             │ User taps on practitioner
             │
┌────────────▼────────────────────────────────────────────┐
│              VIEWMODEL LAYER                            │
│  PractitionerViewModel receives request                 │
│  Calls API (or uses local data)                         │
│  Converts response to model objects                     │
│  Notifies listeners of state change                     │
└────────────┬────────────────────────────────────────────┘
             │
┌────────────▼────────────────────────────────────────────┐
│              MODEL LAYER                                │
│  PractitionerModel objects created                      │
│  Contains all practitioner data                         │
│  Ready for UI to display                               │
└────────────┬────────────────────────────────────────────┘
             │
             │ Models passed back to UI
             │
┌────────────▼────────────────────────────────────────────┐
│              UI UPDATES                                 │
│  HomePage rebuilds with new data                        │
│  Lists practitioners dynamically                        │
│  User can interact further                             │
└─────────────────────────────────────────────────────────┘
```

---

## 📍 KEY FEATURES & HOW THEY WORK

### 1. PRACTITIONER BROWSING

```
Browse Specialists
    ↓
View All Practitioners in Category
    ↓
See Ratings & Info
    ↓
Tap to View Details
```

### 2. SEARCH FUNCTIONALITY

```dart
TextField(
  hintText: "Find a practitioner",
  onChanged: (value) {
    // Filter practitioners by name/specialty
    viewModel.getAllPractitioners(value, ...);
  }
)
```

### 3. FAVORITES/LIKED PRACTITIONERS

```dart
bool isLiked = practitioner.isLiked;

// Toggle favorite
setState(() {
  isLiked = !isLiked;
});

// Save to preferences
SharedPreferences.getInstance()
  .setBool('favorite_${practitioner.id}', isLiked);
```

### 4. APPOINTMENT BOOKING

```
Select Practitioner
    ↓
View Available Slots (getAvailableSlots)
    ↓
Choose Date & Time
    ↓
Confirm Booking
    ↓
Save to AppointmentModel
    ↓
Send to API
```

### 5. PERSISTENT DATA (SharedPreferences)

```dart
// Save user login info
SharedPreferences prefs = await SharedPreferences.getInstance();
prefs.setString('id', userId);
prefs.setString('userType', accountType); // 'Patient' or 'Doctor'

// Retrieve on app startup
var id = prefs.getString('id');
var userType = prefs.getString('userType');
```

---

## 🔌 API INTEGRATION POINTS

The app is designed to work with a backend API:

```dart
const String BASE_URL = "http://api.telehealth.com/api/";

// Endpoints used:
/api/getPractitioners      // Get list of practitioners
/api/getAvailableSlots     // Get available appointment times
/api/bookAppointment       // Create appointment
/api/getAppointments       // Retrieve user appointments
/api/getLabTests           // Get lab test options
/api/placeOrder            // Place medicine order
```

**Current Status:** Uses local sample data (can be switched to real API)

---

## 📦 DEPENDENCIES & LIBRARIES

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^4.3.2+2          # State management
  shared_preferences: ^0.5.8   # Local storage
  http: ^0.12.1               # API calls
  intl: ^0.16.1               # Date/time formatting
  cached_network_image: ^2.3.3 # Image caching
  google_maps_flutter: ^1.0.6  # Location/maps
  url_launcher: ^5.7.8         # Open URLs
  # ... and more
```

---

## 🎯 COMPLETE USER FLOW

```
1. USER LAUNCHES APP
   ↓
2. SPLASH SCREEN (2 seconds)
   - Check if user logged in
   - Load user profile from SharedPreferences
   ↓
3. ROUTING DECISION
   ├─ If logged in → Go to Dashboard
   ├─ If not → Go to Login Page
   │
4. HOME PAGE / DASHBOARD
   - Load practitioner list (16 unique profiles)
   - Display in categories by specialty
   - Show search bar
   ↓
5. USER INTERACTION OPTIONS
   ├─ Search for practitioner
   ├─ Browse by specialty
   ├─ View category cards
   ├─ Sort/filter results
   │
6. SELECT PRACTITIONER
   - Tap on practitioner card
   ↓
7. DETAIL PAGE
   - View full profile
   - See ratings & reviews
   - Check available times
   - Read professional summary
   ↓
8. BOOK APPOINTMENT
   - Select date & time
   - Confirm booking
   - Save appointment
   ↓
9. CONFIRMATION
   - Show appointment details
   - Save to local storage
   - Sync with backend API
```

---

## 🛠️ CUSTOMIZATION POINTS

To customize this app:

1. **Change Practitioners Data**
   - Edit `lib/src/model/practitioners_data.dart`
   - Add/remove practitioners

2. **Modify UI Styling**
   - Edit `lib/src/theme/theme.dart`
   - Edit `lib/src/theme/light_color.dart`

3. **Change App Name**
   - Update `pubspec.yaml` name field
   - Update `main.dart` title

4. **Add New Features**
   - Create new ViewModel in `lib/src/viewModel/`
   - Create new Page in `lib/src/pages/`
   - Add route in `lib/src/config/route.dart`
   - Add provider in `main.dart`

---

## 🚀 RUNNING THE APP

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Run in release mode
flutter run --release

# Build APK
flutter build apk

# Build iOS
flutter build ios
```

---

## 📊 PROJECT STRUCTURE SUMMARY

```
lib/
├── main.dart                          # App entry point & providers
├── src/
│   ├── config/
│   │   └── route.dart                # Navigation routing
│   ├── model/
│   │   ├── practitioner_model.dart   # Practitioner data model
│   │   ├── practitioners_data.dart   # Sample data (16 profiles)
│   │   ├── appointment_model.dart    # Appointment data
│   │   └── ...                       # Other models
│   ├── viewModel/
│   │   ├── doctor_view_model.dart    # Practitioner business logic
│   │   ├── auth_view_model.dart      # Authentication logic
│   │   ├── appointment_view_model.dart
│   │   └── ...                       # Other viewmodels
│   ├── pages/
│   │   ├── splash_page.dart          # Initial screen
│   │   ├── home_page_refactored.dart # Main dashboard
│   │   ├── detail_page.dart          # Practitioner details
│   │   ├── login_page.dart           # Login screen
│   │   └── ...                       # Other pages
│   ├── widgets/
│   │   ├── rating_start.dart         # Rating display widget
│   │   ├── progress_widget.dart      # Loading indicator
│   │   └── ...                       # Custom widgets
│   └── theme/
│       ├── theme.dart                # App theme
│       ├── light_color.dart          # Color palette
│       └── text_styles.dart          # Text styling
└── test/
    └── widget_test.dart              # Unit tests
```

---

## 🎓 SUMMARY

**The Telehealth Platform works by:**

1. **Launching** with a splash screen that checks user login status
2. **Loading** 16 unique practitioner profiles from local data
3. **Displaying** them in the home page with categories and search
4. **Allowing** users to browse, search, and filter practitioners
5. **Navigating** to detail pages with custom animations
6. **Managing state** through ViewModels and the Provider package
7. **Storing** user preferences locally using SharedPreferences
8. **Integrating** with backend APIs (ready for real backend)
9. **Styling** consistently with a light theme and professional colors
10. **Supporting** appointment booking, e-shop, and lab test features

The architecture is clean, scalable, and ready for production deployment!

---

**Created:** November 14, 2025  
**Project:** Telehealth Platform  
**Architecture:** MVVM + Provider Pattern  
**Status:** Fully Documented ✅
