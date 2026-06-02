# Flutter Multi-Screen Application Development

---

## 👨‍🎓 Student Information

| Field | Details |
|-------|---------|
| **Student Name** | Muhammad Hamza Tariq |
| **Student ID** | SE221078 |
| **Course** | Mobile Application Development |
| **Course Code** | SE-4308-CS-252-BS-SE-8A |
| **University** | DHA Suffa University |
| **Semester** | Spring 2026 |
| **Due Date** | Tuesday, 12 May 2026 |

---

## 📌 Project Overview

This project is an extension of a Flutter authentication application.  
It includes **REST API integration using JSONPlaceholder** and full **CRUD operations**.

---

## 🌐 API Used

- **API:** JSONPlaceholder  
- **Base URL:** https://jsonplaceholder.typicode.com/posts  
- **Documentation:** https://jsonplaceholder.typicode.com/guide  

---

## 📡 API Endpoints

| Operation | Method | Endpoint |
|----------|--------|----------|
| Read | GET | /posts |
| Create | POST | /posts |
| Update | PUT | /posts/{id} |
| Delete | DELETE | /posts/{id} |

---

## ⚙️ Core Features

### 🔐 Authentication
- Register Screen  
- Login Screen  
- Form Validation  
- Password Toggle  
- Remember Me  

---

### 📊 Dashboard
- Subject List  
- Navigation  
- Logout  

---

### 📡 CRUD Operations

- GET → Fetch Courses  
- POST → Add Course  
- PUT/PATCH → Update Course  
- DELETE → Remove Course  

---

## 📸 Screenshots

### 1. Register Screen
![Register Screen](screenshots/register.png)

---

### 2. Login Screen
![Login Screen](screenshots/login.png)

---

### 3. Dashboard Screen(GET API)
![Dashboard Screen](screenshots/dashboard.png)

---

### 5. Add Course (POST API)
![Add Course](screenshots/add.png)

---

### 6. Edit Course (PUT API)
![Edit Course](screenshots/edit.png)

---

### 7. Delete Course (DELETE API)
![Delete Course](screenshots/delete.png)

---

## 🏗 Architecture

The project follows a clean separation of concerns:

### 🔹 Service Layer (API Calls)
All API-related operations (GET, POST, PUT, DELETE) are handled in a separate service file (`CourseService`).  
This keeps backend communication independent from UI and makes the code reusable and maintainable.

---

### 🔹 Controller (State Management)
The `CourseController` manages the application state, including:

- Loading state  
- Success state  
- Error handling  
- Data storage (courses list)  

It acts as a bridge between UI and Service Layer.

---

### 🔹 UI Layer (Screens Only)
All screens (Login, Dashboard, Courses) are responsible only for:

- Displaying data  
- Handling user input  
- Navigating between screens  
- Showing API data received from controller  

---

## 🌿 Git Branch

This project is developed in the following feature branch:

`feature/course-api-integration`
