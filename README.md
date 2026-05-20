# TaskFlow — Role-Based Student Task Management System

A full-stack web application featuring **Admin and User role-based dashboards**, JWT authentication, MySQL database integration, and complete task management functionality.

---

## 🚀 Tech Stack

| Layer      | Technology                        |
|------------|-----------------------------------|
| Frontend   | React.js + Vite                   |
| Backend    | Node.js + Express.js              |
| Database   | MySQL (via mysql2)                |
| Auth       | JWT (jsonwebtoken)                |
| Security   | bcryptjs (password hashing)       |
| Styling    | Pure CSS (no Bootstrap/Tailwind)  |

---

## 📁 Project Structure

```
role-based-task-management/
├── database.sql                  ← Run this in MySQL first
├── backend/
│   ├── server.js                 ← Express server entry point
│   ├── package.json
│   ├── .env.example              ← Copy to .env and fill in values
│   ├── config/
│   │   └── db.js                 ← MySQL connection pool
│   ├── middleware/
│   │   ├── authMiddleware.js     ← JWT token verification
│   │   └── roleMiddleware.js     ← Role-based access control
│   ├── routes/
│   │   ├── authRoutes.js
│   │   ├── userRoutes.js
│   │   └── taskRoutes.js
│   └── controllers/
│       ├── authController.js     ← Register, login, me
│       ├── userController.js     ← Get all users
│       └── taskController.js     ← CRUD for tasks
└── frontend/
    ├── index.html
    ├── vite.config.js
    ├── package.json
    └── src/
        ├── main.jsx
        ├── App.jsx               ← Router setup
        ├── api.js                ← Axios instance with JWT
        ├── style.css             ← All styles (dark theme)
        ├── components/
        │   ├── Navbar.jsx
        │   ├── ProtectedRoute.jsx ← Redirects if no token
        │   └── RoleRoute.jsx      ← Redirects if wrong role
        └── pages/
            ├── Home.jsx
            ├── Login.jsx
            ├── Register.jsx
            ├── AdminDashboard.jsx
            └── UserDashboard.jsx
```

---

## ⚙️ Prerequisites

Make sure you have these installed:
- **Node.js** v16 or higher — https://nodejs.org
- **MySQL** 8.0 or higher — https://dev.mysql.com/downloads/
- **Git** (optional)

---

## 🛠️ Installation & Setup

### Step 1: Set Up the Database

Open MySQL Workbench or MySQL command line and run:

```sql
-- Option A: Copy-paste from database.sql file
-- Option B: Run this command in PowerShell:
mysql -u root -p < database.sql
```

This creates:
- Database: `student_task_management`
- Tables: `users`, `tasks`
- Default admin: `admin@taskmanager.com` / `Admin@123`

---

### Step 2: Configure Backend

```powershell
# Navigate to backend folder
cd role-based-task-management\backend

# Copy environment file
copy .env.example .env
```

Open `.env` and fill in your MySQL password:

```env
PORT=5000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password_here
DB_NAME=student_task_management
JWT_SECRET=mySecretKey12345ChangeMeInProduction
```

---

### Step 3: Install & Run Backend

```powershell
# Install dependencies
npm install

# Run in development mode (with auto-restart)
npm run dev

# OR run normally
npm start
```

You should see:
```
✅ MySQL Database connected successfully!
========================================
  🚀 Server running on port 5000
  📡 API URL: http://localhost:5000
========================================
```

---

### Step 4: Install & Run Frontend

Open a **new PowerShell window**:

```powershell
# Navigate to frontend folder
cd role-based-task-management\frontend

# Install dependencies
npm install

# Start development server
npm run dev
```

You should see:
```
  VITE v4.x.x  ready in xxx ms
  ➜  Local: http://localhost:5173/
```

---

## 🌐 Access the App

Open your browser and go to: **http://localhost:5173**

---

## 🧪 Testing Instructions

### Test Admin Flow:
1. Go to http://localhost:5173
2. Click **Login**
3. Enter: `admin@taskmanager.com` / `Admin@123`
4. You'll land on the **Admin Dashboard**
5. Create a task and assign it to a user
6. Edit task status, title, description
7. Delete a task
8. View all registered users

### Test User Flow:
1. Go to http://localhost:5173/register
2. Register a new account (select role: User)
3. Login with your new account
4. You'll land on the **User Dashboard**
5. View tasks assigned by admin
6. Click "Start Task" to mark as In Progress
7. Click "Mark Complete" to finish
8. Click "Reopen Task" to go back

### Test Role Protection:
- Try visiting `/admin` while logged in as a user → redirected
- Try visiting `/dashboard` while logged in as admin → redirected
- Try visiting `/admin` without logging in → redirected to login

---

## 📡 API Endpoints

### Auth Routes
| Method | Endpoint             | Description              | Auth Required |
|--------|----------------------|--------------------------|---------------|
| POST   | /api/auth/register   | Register new user        | No            |
| POST   | /api/auth/login      | Login and get token      | No            |
| GET    | /api/auth/me         | Get current user info    | Yes (any)     |

### User Routes
| Method | Endpoint   | Description          | Auth Required |
|--------|------------|----------------------|---------------|
| GET    | /api/users | Get all users        | Yes (Admin)   |

### Task Routes
| Method | Endpoint        | Description                          | Auth Required        |
|--------|-----------------|--------------------------------------|----------------------|
| POST   | /api/tasks      | Create task                          | Yes (Admin)          |
| GET    | /api/tasks      | Get tasks (Admin: all, User: own)    | Yes (Any)            |
| PUT    | /api/tasks/:id  | Update task (Admin: full, User: status) | Yes (Any)         |
| DELETE | /api/tasks/:id  | Delete task                          | Yes (Admin)          |

---

## 🔐 Security Features

- **JWT Authentication**: Tokens expire in 24 hours
- **bcryptjs**: Passwords hashed with salt rounds = 10
- **Role Middleware**: Admin-only routes protected at backend
- **Frontend Route Guards**: ProtectedRoute + RoleRoute components
- **No Password Exposure**: Password never returned in API responses
- **Input Validation**: Server-side checks on all inputs

---

## 🎨 UI Features

- Dark modern theme with CSS variables
- Animated page loads with `fadeInUp` keyframes
- Hover transitions on cards and buttons
- Status badges with color coding:
  - 🟡 Pending
  - 🔵 In Progress
  - 🟢 Completed
- Role badges: Admin (purple), User (grey)
- Responsive design for mobile
- Modal dialogs for edit/delete confirmation
- Loading spinners and empty states

---

## 🗃️ Database Schema

### users table
| Column     | Type                        | Notes                     |
|------------|-----------------------------|---------------------------|
| id         | INT AUTO_INCREMENT PK       |                           |
| name       | VARCHAR(100)                |                           |
| email      | VARCHAR(100) UNIQUE         |                           |
| password   | VARCHAR(255)                | bcrypt hash               |
| role       | ENUM('admin','user')        | default: 'user'           |
| created_at | TIMESTAMP                   | auto-generated            |

### tasks table
| Column      | Type                                | Notes              |
|-------------|-------------------------------------|--------------------|
| id          | INT AUTO_INCREMENT PK               |                    |
| title       | VARCHAR(150)                        |                    |
| description | TEXT                                |                    |
| status      | ENUM('pending','in_progress','completed') | default: 'pending' |
| assigned_to | INT FK → users(id)                  |                    |
| created_by  | INT FK → users(id)                  |                    |
| created_at  | TIMESTAMP                           | auto-generated     |

---

## 📸 Screenshots Checklist

For internship submission, take screenshots of:
- [ ] Home landing page
- [ ] Register page
- [ ] Login page
- [ ] Admin Dashboard — stats cards
- [ ] Admin Dashboard — create task form
- [ ] Admin Dashboard — tasks list with edit/delete
- [ ] Admin Dashboard — users table
- [ ] User Dashboard — assigned tasks
- [ ] User Dashboard — task with status buttons
- [ ] Task status change (pending → in progress → completed)
- [ ] Role protection (try accessing wrong dashboard)

---

## 📦 ZIP Submission Steps

1. Delete `node_modules` from both frontend and backend:
   ```powershell
   Remove-Item -Recurse -Force backend\node_modules
   Remove-Item -Recurse -Force frontend\node_modules
   ```
2. Make sure `.env` is NOT included (only `.env.example`)
3. Zip the entire `role-based-task-management` folder
4. Name it: `YourName_TaskManagement_Project.zip`

---

## 🏗️ Architecture Explanation

```
Browser (React)
    ↕  HTTP/JSON
Express Server (Node.js)
    ↕  
JWT Middleware → validates token
Role Middleware → checks role
    ↕
Controllers (business logic)
    ↕  SQL Queries
MySQL Database
```

**Flow:**
1. User logs in → backend returns JWT token
2. Frontend stores token in localStorage
3. Every API request sends token in Authorization header
4. authMiddleware verifies token on each request
5. roleMiddleware checks role for admin-only routes
6. Controllers query MySQL and return JSON responses
7. React updates UI based on responses

---

## 💡 Key Concepts Used

- **JWT (JSON Web Tokens)**: Stateless authentication — server doesn't need to store sessions
- **bcryptjs**: One-way password hashing — original password can never be recovered
- **Protected Routes**: Frontend redirects unauthenticated/unauthorized users
- **Role-Based Access Control (RBAC)**: Different permissions for admin vs user
- **MySQL Connection Pool**: Efficient database connection management
- **Axios Interceptors**: Automatically attach/handle auth tokens

---

## 🤝 Author

Built as an Advanced Level Full Stack Internship Project demonstrating:
- Full-stack JavaScript development
- Secure authentication implementation
- Role-based authorization
- RESTful API design
- React component architecture
- Database design and integration
