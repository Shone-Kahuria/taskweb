# 🐝 TaskNest - Student Task Manager

<div align="center">

![TaskNest Logo](https://img.shields.io/badge/TaskNest-Student%20Task%20Manager-FFC107?style=for-the-badge&logo=flask&logoColor=black)

**Stay organized, stay productive. Like bees in a hive!**

[![Python](https://img.shields.io/badge/Python-3.8+-3776AB?style=flat&logo=python&logoColor=white)](https://www.python.org/)
[![Flask](https://img.shields.io/badge/Flask-3.0.0-000000?style=flat&logo=flask&logoColor=white)](https://flask.palletsprojects.com/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-13+-336791?style=flat&logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3-7952B3?style=flat&logo=bootstrap&logoColor=white)](https://getbootstrap.com/)

</div>

## 📋 Table of Contents

- [About](#about)
- [Features](#features)
- [Screenshots](#screenshots)
- [Technology Stack](#technology-stack)
- [Installation](#installation)
- [Configuration](#configuration)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Database Schema](#database-schema)
- [API Endpoints](#api-endpoints)
- [Contributing](#contributing)
- [License](#license)

## 🎯 About

**TaskNest** is a comprehensive student task management application designed to help learners stay organized and productive. With a beautiful bee-themed interface inspired by the efficiency of a beehive, TaskNest provides students with powerful tools to manage assignments, track progress, set reminders, and never miss important deadlines like CATs and exams.

## ✨ Features

### 🎓 Task Management
- **Create, Edit, and Delete Tasks** - Full CRUD operations for task management
- **Task Categories** - Organize tasks by type (Assignment, Project, Exam, CAT, General)
- **Priority Levels** - Set priority (High, Medium, Low) with visual indicators
- **Deadline Tracking** - Never miss a deadline with countdown timers
- **Status Management** - Track tasks as Pending, In Progress, or Completed
- **Task Filters** - Filter by status, category, and priority

### 🔔 Smart Reminders
- **Automated Reminders** - Automatic reminders 1 day before task deadlines
- **Custom Reminders** - Set custom reminders for any date and time
- **Reminder History** - View past and upcoming reminders
- **Task-Linked Reminders** - Associate reminders with specific tasks

### 📊 Progress Tracking
- **Visual Progress Bars** - Track completion percentage for each task
- **Progress History** - View historical progress updates with notes
- **Dashboard Analytics** - Comprehensive statistics and insights
- **Completion Rate** - Monitor overall productivity metrics

### 📅 Calendar View
- **Monthly/Weekly/Daily Views** - Multiple calendar perspectives
- **Color-Coded Events** - Priority-based color coding for easy identification
- **Interactive Calendar** - Click events to edit tasks directly
- **Deadline Visualization** - See all deadlines at a glance

### 👤 User Management
- **Secure Authentication** - Login and registration with password hashing
- **User Profiles** - Personalized user profiles with class information
- **Session Management** - Secure session handling

### 🎨 Beautiful UI/UX
- **Bee Theme** - Gorgeous honeycomb-inspired design with yellow and black colors
- **Responsive Design** - Works perfectly on desktop, tablet, and mobile
- **Bootstrap 5** - Modern, professional interface
- **Smooth Animations** - Delightful user experience with fade-in effects
- **Custom Icons** - Bootstrap Icons throughout

## 📸 Screenshots

*(Your wireframes and diagrams are included in the project)*

- Dashboard with statistics and upcoming tasks
- Task list with filters and priority indicators
- Calendar view with color-coded events
- Progress tracking interface
- Reminder management system

## 🛠️ Technology Stack

### Backend
- **Python 3.8+** - Core programming language
- **Flask 3.0.0** - Web framework
- **SQLAlchemy** - ORM for database operations
- **Flask-Login** - User session management
- **Flask-WTF** - Form handling and validation
- **APScheduler** - Background task scheduling for reminders
- **Werkzeug** - Password hashing and security

### Frontend
- **HTML5** - Markup
- **CSS3** - Custom styling with honeycomb patterns
- **Bootstrap 5.3** - Responsive UI framework
- **Bootstrap Icons** - Icon library
- **FullCalendar.js** - Interactive calendar component
- **jQuery** - JavaScript library

### Database
- **PostgreSQL** - Primary database
- **Flask-Migrate** - Database migrations

## 📦 Installation

### Prerequisites

- Python 3.8 or higher
- PostgreSQL 13 or higher
- pip (Python package manager)

### Step 1: Clone the Repository

```bash
git clone https://github.com/yourusername/tasknest.git
cd tasknest
```

### Step 2: Create Virtual Environment

**Windows:**
```powershell
python -m venv venv
.\venv\Scripts\activate
```

**macOS/Linux:**
```bash
python3 -m venv venv
source venv/bin/activate
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Set Up PostgreSQL Database

1. Install PostgreSQL if not already installed
2. Create a new database:

```sql
CREATE DATABASE tasknest;
CREATE USER tasknest_user WITH PASSWORD 'your_password';
GRANT ALL PRIVILEGES ON DATABASE tasknest TO tasknest_user;
```

### Step 5: Configure Environment Variables

Create a `.env` file in the project root:

```bash
cp .env.example .env
```

Edit `.env` with your configuration:

```env
SECRET_KEY=your-secret-key-here-change-this-in-production
DATABASE_URL=postgresql://tasknest_user:your_password@localhost:5432/tasknest
FLASK_APP=app.py
FLASK_ENV=development
```

### Step 6: Initialize Database

```bash
python
>>> from app import app, db
>>> with app.app_context():
...     db.create_all()
>>> exit()
```

### Step 7: Run the Application

```bash
python app.py
```

Visit `http://localhost:5000` in your browser.

## ⚙️ Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `SECRET_KEY` | Flask secret key for sessions | `dev-secret-key-change-in-production` |
| `DATABASE_URL` | PostgreSQL connection string | `postgresql://postgres:postgres@localhost:5432/tasknest` |
| `FLASK_APP` | Application entry point | `app.py` |
| `FLASK_ENV` | Environment (development/production) | `development` |

### Database Configuration

The application uses SQLAlchemy for database operations. The database schema includes:

- **users** - User accounts
- **tasks** - Task information
- **reminders** - Reminder schedules
- **progress** - Progress tracking records
- **exams** - Exam information

## 🚀 Usage

### Creating an Account

1. Navigate to the home page
2. Click "Sign Up" or "Get Started"
3. Fill in your details (username, email, full name, class)
4. Create a password
5. Click "Sign Up"

### Managing Tasks

**Create a Task:**
1. Go to "Tasks" in the navigation
2. Click "New Task"
3. Enter task details (title, description, category, priority, deadline)
4. Click "Save Task"

**Update Task Progress:**
1. Go to task list
2. Click "Progress" on any task
3. Select completion percentage
4. Add notes
5. Click "Update Progress"

**Mark Task as Complete:**
1. Find the task in your list
2. Click "Complete" button
3. Task will be marked as 100% complete

### Setting Reminders

**Automatic Reminders:**
- When you create a task, a reminder is automatically set for 1 day before the deadline

**Custom Reminders:**
1. Go to "Reminders" in navigation
2. Click "New Reminder"
3. Enter title, message, and time
4. Click "Set Reminder"

### Using the Calendar

1. Click "Calendar" in navigation
2. View tasks by month, week, or day
3. Color-coded by priority:
   - **Red** - High priority
   - **Orange** - Medium priority
   - **Green** - Low priority
4. Click on any task to edit it

### Dashboard Features

The dashboard provides:
- Total task count
- Completed tasks count
- Pending tasks count
- Completion rate percentage
- Upcoming tasks (next 5)
- Overdue tasks
- Upcoming reminders
- Quick action buttons

## 📁 Project Structure

```
taskweb/
├── app.py                  # Main application file
├── config.py               # Configuration settings
├── models.py               # Database models
├── forms.py                # WTForms definitions
├── requirements.txt        # Python dependencies
├── .env.example           # Environment variables template
├── .gitignore             # Git ignore rules
├── README.md              # This file
│
├── static/
│   └── css/
│       └── style.css      # Custom CSS (bee theme)
│
└── templates/
    ├── base.html          # Base template with navigation
    ├── index.html         # Landing page
    ├── login.html         # Login page
    ├── register.html      # Registration page
    ├── dashboard.html     # Main dashboard
    ├── tasks.html         # Task list view
    ├── task_form.html     # Task create/edit form
    ├── progress.html      # Progress tracking
    ├── reminders.html     # Reminder list
    ├── reminder_form.html # Reminder form
    ├── calendar.html      # Calendar view
    └── profile.html       # User profile
```

## 🗄️ Database Schema

### Users Table
```sql
- id (Primary Key)
- username (Unique)
- email (Unique)
- password_hash
- full_name
- class_name
- created_at
```

### Tasks Table
```sql
- id (Primary Key)
- title
- description
- category (assignment, exam, cat, project, general)
- priority (low, medium, high)
- status (pending, in_progress, completed)
- deadline
- created_at
- updated_at
- completed_at
- user_id (Foreign Key)
```

### Reminders Table
```sql
- id (Primary Key)
- title
- message
- reminder_time
- is_sent
- created_at
- user_id (Foreign Key)
- task_id (Foreign Key, nullable)
```

### Progress Table
```sql
- id (Primary Key)
- progress_percentage
- notes
- recorded_at
- user_id (Foreign Key)
- task_id (Foreign Key)
```

## 🔌 API Endpoints

### Authentication
- `GET /` - Landing page
- `GET /register` - Registration form
- `POST /register` - Create account
- `GET /login` - Login form
- `POST /login` - Authenticate user
- `GET /logout` - Logout user

### Dashboard
- `GET /dashboard` - Main dashboard with statistics

### Tasks
- `GET /tasks` - List all tasks (with filters)
- `GET /task/new` - New task form
- `POST /task/new` - Create task
- `GET /task/<id>/edit` - Edit task form
- `POST /task/<id>/edit` - Update task
- `POST /task/<id>/delete` - Delete task
- `POST /task/<id>/complete` - Mark task complete
- `GET /task/<id>/progress` - View task progress
- `POST /task/<id>/progress` - Update progress

### Reminders
- `GET /reminders` - List reminders
- `GET /reminder/new` - New reminder form
- `POST /reminder/new` - Create reminder
- `POST /reminder/<id>/delete` - Delete reminder

### Calendar
- `GET /calendar` - Calendar view
- `GET /api/tasks` - JSON API for calendar events

### Profile
- `GET /profile` - User profile page

## 🎨 Theme Customization

The bee theme uses these primary colors:

```css
--honey-yellow: #FFC107
--honey-gold: #FFB300
--honey-dark: #FFA000
--bee-black: #212529
--bee-dark: #1a1d20
--honeycomb-bg: #FFF8E1
```

To customize, edit `static/css/style.css`.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 👨‍💻 Author

Created with ❤️ and 🐝 by the TaskNest Team

## 🙏 Acknowledgments

- Inspired by the efficiency and organization of bee hives
- Built with Flask and Bootstrap
- Icons by Bootstrap Icons
- Calendar by FullCalendar

## 📞 Support

For support, email support@tasknest.com or open an issue in the repository.

---

<div align="center">

**Happy Task Managing! 🐝🍯**

Made with 💛 for students everywhere

</div>
