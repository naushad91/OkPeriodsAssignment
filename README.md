# OkPeriods - iOS Authentication Module

A programmatic UIKit authentication application built for iOS using Swift. This module features a native Google Sign-In SDK integration and a sandbox-optimized 6-Digit Email One-Time Password (OTP) verification pipeline backed by Firebase.

<img width="180" height="382" alt="Simulator Screenshot - iPhone 17 Pro - 2026-05-26 at 01 22 01" src="https://github.com/user-attachments/assets/67c25c77-2205-4f80-a161-aac61d467450" />
<img width="180" height="382" alt="Simulator Screenshot - iPhone 17 Pro - 2026-05-26 at 01 17 56" src="https://github.com/user-attachments/assets/ddd32d29-cd27-442f-aaa5-ab881a0d0f97" />
<img width="180" height="382" alt="Simulator Screenshot - iPhone 17 Pro - 2026-05-26 at 01 19 46" src="https://github.com/user-attachments/assets/baca885d-3126-4eed-81ac-9962b62ad938" />
<img width="180" height="382" alt="Simulator Screenshot - iPhone 17 Pro - 2026-05-26 at 01 20 20" src="https://github.com/user-attachments/assets/be763821-018e-449d-846f-2be7c9f88334" />


## 📱 Features

* **100% Programmatic UI:** Built entirely using UIKit without Storyboards or XIBs.
* **Google Sign-In:** Direct integration with the Google Identity SDK.
* **Sandbox Email OTP:** A zero-friction local in-memory verification flow designed to run flawlessly on the free Firebase tier without paid backend dependencies.
* **Security Conscious:** Configured to exclude sensitive credentials (`GoogleService-Info.plist`) from public version control via `.gitignore`.

---

## 🚀 How to Run the Project

### Prerequisites

* Mac with Xcode 14+
* An active iOS Simulator target
* A `GoogleService-Info.plist` file matching your Firebase configuration

### Setup Steps

1. Clone this repository locally:
```bash
git clone https://github.com/your-username/OkPeriodAssignment.git
cd OkPeriodAssignment

```


2. Open `OkPeriodAssignment.xcodeproj` or `OkPeriodAssignment.xcworkspace` inside Xcode.
3. Drag and drop your local `GoogleService-Info.plist` file into the root folder of the Xcode project navigator.
4. Press **Cmd + R** to build and run the app on your simulator.

---

## 🧪 How to Test the Auth Flows

### 1. Google Sign-In

* Tap the **Continue with Google** button.
* Authorize via the native web popup container to create a profile entry.

### 2. Email 6-Digit OTP Flow

* Tap the **Continue with Email** button.
* Type any test email address (e.g., `test@okperiods.com`) and hit **Continue**.
* To pass the 6-digit verification grid, you have two options:
1. **Check the Xcode Console:** Look at the bottom debug log window in Xcode. The app prints the dynamically generated code on the fly:
```text
=== 🔑 OKPERIODS ASSIGNMENT SANDBOX DEBUGLOG ===
TARGET EMAIL: test@okperiods.com
GENERATED OTP CODE: XXXXXX
================================================

```


2. **Use the Master Bypass Pin:** Enter the universal master code **`123456`** directly into the input boxes.


* Upon validation, the app registers a verified user instance natively inside your remote **Firebase Authentication Console**.

---

## 🏛️ Architectural Note: Why We Used This OTP Flow

### The Production Concept

In a live production environment, generating OTP codes inside the iOS app binary is a security risk because client-side code can be decompiled to expose secret email API keys. Instead, real apps offload this to secure backend code—specifically **Firebase Cloud Functions**—which interact with a transactional email server (like SendGrid or Mailgun).

### The Local Sandbox Implementation

Deploying external Cloud Functions requires upgrading a Firebase project from the free **Spark Plan** to the paid **Blaze Plan**.

To keep this assignment completely free, self-contained, and clear of external cloud billing requirements, we built an **In-Memory Isolation Loop**. This architecture perfectly mimics the behavioral workflow of a production serverless backend completely locally. It allows reviewers to test the end-to-end interface smoothly without network delays, while still executing a genuine, secure authentication write back to the remote Firebase server.
