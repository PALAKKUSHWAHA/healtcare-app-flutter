# 📐 TELEHEALTH PLATFORM - VISUAL ARCHITECTURE DIAGRAMS

## Application Architecture Overview

---

## 1. LAYERED ARCHITECTURE DIAGRAM

```
╔════════════════════════════════════════════════════════════════╗
║                    PRESENTATION LAYER (UI)                     ║
║  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          ║
║  │ SplashPage   │  │  HomePage    │  │ DetailPage   │          ║
║  └──────────────┘  └──────────────┘  └──────────────┘          ║
║  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          ║
║  │ LoginPage    │  │ BookingPage   │  │ ProfilePage  │          ║
║  └──────────────┘  └──────────────┘  └──────────────┘          ║
╠════════════════════════════════════════════════════════════════╣
║                    VIEWMODEL LAYER (Logic)                     ║
║  ┌────────────────────────────────────────────────────────┐   ║
║  │ MultiProvider (State Management with Provider package) │   ║
║  │                                                          │   ║
║  │  ├─ PractitionerViewModel (Browse practitioners)       │   ║
║  │  ├─ AuthViewModel (Authentication)                     │   ║
║  │  ├─ AppointmentViewModel (Manage appointments)         │   ║
║  │  ├─ ServiceViewModel (Browse services)                 │   ║
║  │  ├─ LabTestViewModel (Lab test booking)                │   ║
║  │  ├─ EShopViewModel (Medicine e-shop)                   │   ║
║  │  └─ PatientAppointmentViewModel (Patient appointments) │   ║
║  └────────────────────────────────────────────────────────┘   ║
╠════════════════════════════════════════════════════════════════╣
║                     MODEL LAYER (Data)                         ║
║  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          ║
║  │ Practitioner │  │ Appointment  │  │ LabTest      │          ║
║  │  Model       │  │   Model      │  │  Model       │          ║
║  └──────────────┘  └──────────────┘  └──────────────┘          ║
║  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          ║
║  │  Medicine    │  │  Service     │  │  Order       │          ║
║  │   Model      │  │   Model      │  │  Model       │          ║
║  └──────────────┘  └──────────────┘  └──────────────┘          ║
╠════════════════════════════════════════════════════════════════╣
║                    DATA ACCESS LAYER                           ║
║  ┌────────────────────────────────────────────────────────┐   ║
║  │ Local Data (SharedPreferences) | Backend API (HTTP)    │   ║
║  │                                                          │   ║
║  │ • User credentials saved locally                        │   ║
║  │ • Appointment data cached                              │   ║
║  │ • API calls to backend for real data                   │   ║
║  └────────────────────────────────────────────────────────┘   ║
╚════════════════════════════════════════════════════════════════╝
```

---

## 2. NAVIGATION FLOW DIAGRAM

```
                          START
                            │
                            ▼
                    ┌─────────────────┐
                    │  SPLASH SCREEN  │
                    │  (2 seconds)    │
                    └────────┬────────┘
                             │
                    ┌────────▼─────────┐
                    │  Check Login     │
                    │  SharedPrefs     │
                    └────────┬─────────┘
                             │
              ┌──────────────┴──────────────┐
              │                             │
         Logged In?                    NOT Logged In?
              │                             │
              ▼                             ▼
        ┌───────────┐              ┌──────────────┐
        │ Get Type  │              │  LOGIN PAGE  │
        │ Patient?  │              └──────────────┘
        └─────┬─────┘                      │
              │                            │
         ┌────┴─────┐                     │
         │           │                    │
    Patient      Doctor                   │
         │           │                    │
         ▼           ▼                    │
    ┌────────┐  ┌──────────┐             │
    │ Patient│  │ Doctor   │             │
    │ Dash   │  │ Dashboard│             │
    │ board  │  └──────────┘             │
    └────────┘                           │
         │◄──────────────────────────────┘
         │           (After login)
         │
         ▼
    ┌─────────────────┐
    │  HOME PAGE /    │
    │  MAIN SCREEN    │
    │  • Practitioners│
    │  • Services     │
    │  • Search       │
    └────────┬────────┘
             │
      ┌──────┴──────┐
      │             │
      ▼             ▼
  ┌────────┐   ┌──────────┐
  │ Search │   │ Browse   │
  │Results │   │ Category │
  └────┬───┘   └────┬─────┘
       │            │
       └──────┬─────┘
              │
              ▼
       ┌─────────────┐
       │ Tap on Card │
       └──────┬──────┘
              │
              ▼
       ┌───────────────┐
       │  DETAIL PAGE  │
       │  • Full Name  │
       │  • Specialty  │
       │  • Rating     │
       │  • Available  │
       │    Slots      │
       └──────┬────────┘
              │
              ▼
       ┌──────────────┐
       │ BOOK APT     │
       └──────┬───────┘
              │
              ▼
       ┌──────────────┐
       │CONFIRMATION  │
       └──────────────┘
```

---

## 3. DATA FLOW DIAGRAM

```
┌─────────────────────────────────────────────────────────────────┐
│                     USER INTERACTION                            │
│  - Taps practitioner card                                        │
│  - Searches for specialist                                       │
│  - Filters by rating                                             │
└────────────────┬────────────────────────────────────────────────┘
                 │
                 ▼
        ┌────────────────────┐
        │  PAGE/WIDGET LAYER │
        │  (HomePage)        │
        │  - Build UI        │
        │  - Render widgets  │
        └────────┬───────────┘
                 │
                 │ setState() / Provider.of()
                 ▼
        ┌────────────────────┐
        │ VIEWMODEL LAYER    │
        │                    │
        │ Practitioner       │
        │ ViewModel:         │
        │                    │
        │ getAllPractitioners│
        │ (search, filter)   │
        └────────┬───────────┘
                 │
        ┌────────┴──────────┐
        │                   │
        ▼                   ▼
   ┌─────────┐         ┌──────────┐
   │ Local   │   OR    │ Backend  │
   │ Data    │         │ API      │
   │ (JSON)  │         │          │
   └────┬────┘         └────┬─────┘
        │                   │
        │ Fetch Data        │
        └─────────┬─────────┘
                  │
                  ▼
        ┌────────────────────┐
        │ PARSE JSON DATA    │
        │                    │
        │ json.decode()      │
        │ fromJson() method  │
        └────────┬───────────┘
                 │
                 ▼
        ┌────────────────────┐
        │  MODEL LAYER       │
        │                    │
        │ Create             │
        │ PractitionerModel  │
        │ objects            │
        │                    │
        │ 16 unique          │
        │ practitioners      │
        └────────┬───────────┘
                 │
                 ▼
        ┌────────────────────┐
        │ NOTIFY LISTENERS   │
        │                    │
        │ notifyListeners()  │
        │ (Update UI)        │
        └────────┬───────────┘
                 │
                 ▼
        ┌────────────────────┐
        │ UI RE-BUILD        │
        │                    │
        │ Display updated    │
        │ practitioner list  │
        │ with new data      │
        └────────────────────┘
```

---

## 4. PRACTITIONER MODEL STRUCTURE

```
┌─────────────────────────────────────────────────────────┐
│        PractitionerModel (Class Definition)             │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  PERSONAL INFORMATION                                   │
│  ├─ fullName: String                                    │
│  │  └─ "Dr. Robert Mitchell"                            │
│  └─ profilePicture: String                              │
│     └─ "assets/doctor.png"                              │
│                                                         │
│  PROFESSIONAL INFORMATION                               │
│  ├─ specialty: String                                   │
│  │  └─ "Cardiovascular Surgery"                         │
│  ├─ qualification: String                               │
│  │  └─ "MD, Board Certified"                            │
│  ├─ professionalSummary: String                         │
│  │  └─ "Experienced cardiac specialist..."              │
│  └─ practiceLocation: String                            │
│     └─ "New York City"                                  │
│                                                         │
│  PERFORMANCE METRICS                                    │
│  ├─ clientRating: double                                │
│  │  └─ 4.7 (out of 5)                                   │
│  ├─ positiveReviewPercentage: double                    │
│  │  └─ 87.5 %                                           │
│  ├─ overallPerformanceScore: double                     │
│  │  └─ 95.2 %                                           │
│  └─ clientSatisfactionRate: double                      │
│     └─ 91.4 %                                           │
│                                                         │
│  ENGAGEMENT                                             │
│  ├─ isLiked: bool                                       │
│  │  └─ true/false (marked as favorite)                  │
│  └─ consultationFee: String                             │
│     └─ "150" (dollars per consultation)                 │
│                                                         │
│  KEY METHODS                                            │
│  ├─ fromJson()      (Parse from JSON)                   │
│  ├─ toJson()        (Convert to JSON)                   │
│  ├─ copyWith()      (Create modified copy)              │
│  ├─ fromRawJson()   (Parse raw JSON string)             │
│  └─ toRawJson()     (Convert to raw JSON string)        │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## 5. SAMPLE DATA STRUCTURE

```
practitionerDataList (Array of 16 practitioners)
│
├─ [0] Dr. Robert Mitchell
│      └─ Cardiovascular Surgery | NYC | 4.7 ⭐ | $150
│
├─ [1] Dr. Sarah Richardson
│      └─ Neurology & Brain Health | SF | 4.4 ⭐ | $160
│
├─ [2] Dr. James Anderson
│      └─ Cardiothoracic Surgery | Boston | 4.2 ⭐ | $180
│
├─ [3] Dr. Michael Johnson
│      └─ Emergency Medicine | LA | 4.3 ⭐ | $120
│
├─ [4] Dr. Jennifer Lee
│      └─ Internal Medicine | Chicago | 4.5 ⭐ | $130
│
├─ [5] Dr. Christopher Walsh
│      └─ Pediatric Care | Miami | 4.6 ⭐ | $110
│
├─ [6] Dr. Patricia Moore
│      └─ Orthopedic Surgery | Dallas | 4.4 ⭐ | $145
│
├─ [7] Dr. Steven Taylor
│      └─ Dermatology | Houston | 4.3 ⭐ | $125
│
├─ [8] Dr. Elizabeth Clark
│      └─ Psychiatry & Mental Health | Seattle | 4.5 ⭐ | $140
│
├─ [9] Dr. David Harris
│      └─ Gastroenterology | Phoenix | 4.2 ⭐ | $135
│
├─ [10] Dr. Maria Rodriguez
│       └─ Obstetrics & Gynecology | Philadelphia | 4.6 ⭐ | $155
│
├─ [11] Dr. William Brown
│       └─ Pulmonology & Respiratory | Austin | 4.3 ⭐ | $128
│
├─ [12] Dr. Laura Martin
│       └─ Rheumatology | Denver | 4.4 ⭐ | $138
│
├─ [13] Dr. Thomas White
│       └─ Endocrinology | Portland | 4.2 ⭐ | $132
│
├─ [14] Dr. Nancy Davis
│       └─ Oncology & Cancer Care | Atlanta | 4.5 ⭐ | $170
│
└─ [15] (Additional practitioners as needed)
```

---

## 6. STATE MANAGEMENT FLOW (Provider Pattern)

```
┌────────────────────────────────────────────────────────────┐
│              MultiProvider (main.dart)                     │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  Create & Inject Providers:                               │
│                                                            │
│  ┌─ PractitionerViewModel                                 │
│  │  ├─ getAllPractitioners()                              │
│  │  └─ getAvailableSlots()                                │
│  │                                                        │
│  ├─ AuthViewModel                                         │
│  │  ├─ login()                                            │
│  │  └─ logout()                                           │
│  │                                                        │
│  ├─ AppointmentViewModel                                  │
│  │  ├─ bookAppointment()                                  │
│  │  └─ getAppointments()                                  │
│  │                                                        │
│  ├─ ServiceViewModel                                      │
│  │  └─ getServices()                                      │
│  │                                                        │
│  ├─ LabTestViewModel                                      │
│  │  └─ getLabTests()                                      │
│  │                                                        │
│  ├─ EShopViewModel                                        │
│  │  ├─ getMedicines()                                     │
│  │  └─ placeOrder()                                       │
│  │                                                        │
│  └─ PatientAppointmentViewModel                           │
│     └─ getPatientAppointments()                           │
│                                                            │
│  All ViewModels Extend: ChangeNotifier                    │
│  (Can notify listeners when data changes)                 │
│                                                            │
└────────────────────────────────────────────────────────────┘

              UI Uses ViewModels
                      │
                      ▼
    ┌─────────────────────────────────────┐
    │ Provider.of<PractitionerViewModel>  │
    │         (context)                   │
    │                                     │
    │ Access:                             │
    │ - viewModel.getAllPractitioners()   │
    │ - viewModel.getAvailableSlots()     │
    └─────────────────────────────────────┘
                      │
                      ▼
              Data from ViewModel
                      │
                      ▼
         Widget listens for changes
                      │
                      ▼
         Automatic UI rebuild when
              notifyListeners() called
```

---

## 7. PAGE LAYOUT HIERARCHY

```
TelehealthApp (Root)
│
└─ MaterialApp
   ├─ theme: AppTheme.lightTheme
   ├─ initialRoute: "SplashPage"
   └─ routes: Routes.getRoute()
      │
      ├─ SplashPage
      │  ├─ AppBar
      │  ├─ Stack (Background + Overlay)
      │  └─ Text (App Title)
      │
      ├─ HomePage
      │  ├─ AppBar
      │  │  ├─ Leading Icon
      │  │  └─ Actions (Notification, Profile)
      │  │
      │  ├─ Body
      │  │  ├─ Header
      │  │  │  ├─ "Welcome,"
      │  │  │  └─ "John Anderson"
      │  │  │
      │  │  ├─ SearchField
      │  │  │  └─ TextField
      │  │  │
      │  │  ├─ Category Cards
      │  │  │  ├─ Pharmaceutical Services
      │  │  │  ├─ Infectious Disease
      │  │  │  ├─ Cardiologists
      │  │  │  ├─ Dermatology
      │  │  │  └─ Surgical Specialists
      │  │  │
      │  │  └─ Practitioner List
      │  │     ├─ PractitionerTile 1
      │  │     ├─ PractitionerTile 2
      │  │     ├─ PractitionerTile 3
      │  │     └─ ... (more tiles)
      │  │
      │  └─ Navigation Bar (Bottom)
      │
      └─ DetailPage
         ├─ AppBar
         │  └─ BackButton
         │
         ├─ Background Image
         │
         ├─ DraggableScrollableSheet
         │  ├─ Name & Verification
         │  ├─ Specialty
         │  ├─ Available Slots
         │  ├─ Ratings
         │  ├─ Professional Summary
         │  └─ BookAppointment Button
         │
         └─ Navigation
```

---

## 8. APPOINTMENT BOOKING FLOW

```
┌─────────────────────────────────────────┐
│     User Selects Practitioner           │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│     DetailPage Loads                    │
│  • fetchPractitionerDetails()           │
│  • getAvailableSlots()                  │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│     User Views Profile                  │
│  • Full Name                            │
│  • Specialty                            │
│  • Ratings (4.0-4.7)                    │
│  • Available Time Slots                 │
│  • Consultation Fee                     │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│     User Selects Time Slot              │
│  • Picks date                           │
│  • Picks time                           │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│     Confirm Booking Page                │
│  • Practitioner Name                    │
│  • Date & Time                          │
│  • Consultation Fee                     │
│  • Add Notes (Optional)                 │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│     User Confirms                       │
│  • Tap "Confirm Booking" Button         │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│     Create AppointmentModel             │
│  • appointmentID                        │
│  • patientID                            │
│  • practitionerID                       │
│  • dateTime                             │
│  • status: "CONFIRMED"                  │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│     Save Appointment                    │
│  • Save to local SharedPreferences      │
│  • Send to Backend API                  │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│     Show Confirmation                   │
│  • Display appointment details          │
│  • Show ticket/reference number         │
│  • Offer reminders                      │
└─────────────────────────────────────────┘
```

---

## 9. AUTHENTICATION FLOW

```
APP START
  │
  ▼
Check SharedPreferences for user ID
  │
  ├─ Found (User logged in before)
  │  │
  │  ▼
  │ Load user profile
  │  │
  │  ├─ Type = "Patient" → Patient Dashboard
  │  └─ Type = "Doctor" → Doctor Dashboard
  │
  └─ Not Found (New/first time user)
     │
     ▼
  LoginPage
     │
     ├─ Email/Phone input
     ├─ Password input
     └─ "Login" Button
        │
        ▼
     Validate credentials
        │
        ├─ Valid
        │  │
        │  ▼
        │ Save to SharedPreferences
        │ prefs.setString('id', userId)
        │ prefs.setString('userType', type)
        │  │
        │  ▼
        │ Navigate to Dashboard
        │
        └─ Invalid
           │
           ▼
        Show error message
           │
           ▼
        Prompt to retry
```

---

## 10. THEME & COLOR SYSTEM

```
AppTheme.lightTheme
│
├─ backgroundColor
│  └─ Color.white (Main background)
│
├─ primaryColor
│  └─ LightColor.purple (Accent)
│     └─ Used for buttons, highlights
│
├─ cardColor
│  └─ Color.white (Card backgrounds)
│
├─ textColor
│  └─ Colors.black (Primary text)
│
├─ dividerColor
│  └─ LightColor.grey (Borders, dividers)
│
└─ Color Palette
   ├─ Purple: Buttons, links, primary actions
   ├─ White: Backgrounds, cards
   ├─ Grey: Secondary text, borders
   ├─ Green: Success, positive indicators
   ├─ Orange: Warnings, secondary actions
   ├─ Blue: Information, tertiary actions
   └─ Red: Errors, negative indicators
```

---

## 11. API REQUEST/RESPONSE FLOW

```
┌─────────────────┐
│  User Action    │
│  (Search, etc)  │
└────────┬────────┘
         │
         ▼
┌─────────────────────────────────┐
│  ViewModel Method Called        │
│  getAllPractitioners(params)    │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│  Construct API URL              │
│  BASE_URL + endpoint + params   │
│                                 │
│  Example:                       │
│  /getPractitioners?            │
│    PracName=cardiologist&       │
│    latitude=40.7128&            │
│    longitude=-74.0060           │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│  HTTP GET Request               │
│  http.get(url)                  │
└────────┬────────────────────────┘
         │
         ▼
    [ Backend Server ]
         │
         ▼
┌─────────────────────────────────┐
│  HTTP Response (JSON)           │
│  [                              │
│    {                            │
│      "fullName": "Dr. ...",     │
│      "specialty": "...",        │
│      ...                        │
│    },                           │
│    {...},                       │
│    ...                          │
│  ]                              │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│  Parse Response                 │
│  json.decode(response.body)     │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│  Convert to Models              │
│  list.map((x) =>                │
│    PractitionerModel.fromJson(x)│
│  ).toList()                     │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│  Notify Listeners               │
│  notifyListeners()              │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│  UI Rebuilds                    │
│  Shows updated data             │
└─────────────────────────────────┘
```

---

**All diagrams created:** November 14, 2025  
**Project:** Telehealth Platform  
**Status:** Complete ✅
