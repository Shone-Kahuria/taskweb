# 🚀 TaskNest - Quick Start Guide

## ⚡ Get Started in 5 Minutes!

### Step 1: Open PowerShell in Project Directory
```powershell
cd c:\Users\shone\Desktop\taskweb
```

### Step 2: Run Setup Script
```powershell
.\setup.ps1
```

This will:
- ✅ Check Python installation
- ✅ Create virtual environment
- ✅ Install all dependencies
- ✅ Create .env file
- ✅ Initialize database (if PostgreSQL is ready)

### Step 3: Configure Database

**Option A: Use PostgreSQL (Recommended)**
1. Install PostgreSQL from https://www.postgresql.org/download/
2. Create database:
```sql
CREATE DATABASE tasknest;
```
3. Edit `.env` file:
```env
DATABASE_URL=postgresql://postgres:your_password@localhost:5432/tasknest
SECRET_KEY=change-this-to-random-string
```

**Option B: Use Docker (Quick)**
```powershell
docker run --name tasknest-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=tasknest -p 5432:5432 -d postgres:13
```

### Step 4: Initialize Database
```powershell
python init_db.py init
python init_db.py test-user
```

### Step 5: Run Application
```powershell
.\run.ps1
```

OR

```powershell
python app.py
```

### Step 6: Open Browser
Navigate to: **http://localhost:5000**

## 🎓 First Login

Use the test account:
- **Username:** student
- **Password:** password123

OR create your own account by clicking "Sign Up"

## 🐝 What's Next?

1. **Explore the Dashboard** - See your productivity overview
2. **Create Your First Task** - Click "New Task"
3. **Set a Reminder** - Never miss a deadline
4. **Track Progress** - Update your task completion
5. **View Calendar** - Visualize all your tasks

## 📋 Features You'll Love

- ✅ **Task Management** - Create, edit, delete, and organize tasks
- ✅ **Smart Reminders** - Automatic alerts before deadlines
- ✅ **Progress Tracking** - Monitor your completion rate
- ✅ **Calendar View** - See everything at a glance
- ✅ **Beautiful UI** - Bee-themed design with yellow & black
- ✅ **Mobile Responsive** - Works on all devices

## 🛠️ Troubleshooting

### "Module not found" error?
```powershell
.\venv\Scripts\activate
pip install -r requirements.txt
```

### Database connection error?
- Check PostgreSQL is running
- Verify credentials in `.env` file
- Test connection: `psql -U postgres -d tasknest`

### Port 5000 already in use?
```powershell
# Find and kill process
netstat -ano | findstr :5000
taskkill /PID <PID> /F
```

## 📚 Documentation

- **README.md** - Full documentation
- **SETUP.md** - Detailed setup instructions
- **FEATURES.md** - Complete feature list
- **DEVELOPMENT.md** - Developer guide

## 🎯 Quick Commands

```powershell
# Start application
python app.py

# Initialize database
python init_db.py init

# Create test user
python init_db.py test-user

# Reset database (WARNING: Deletes all data!)
python init_db.py reset

# Activate virtual environment
.\venv\Scripts\activate

# Deactivate virtual environment
deactivate
```

## 🌟 Pro Tips

1. Set realistic deadlines for your tasks
2. Use high priority only for urgent items
3. Update progress regularly to stay motivated
4. Check dashboard daily for overview
5. Use categories to organize tasks by type
6. Set reminders 1-2 days before deadlines

## 📞 Need Help?

- Check **SETUP.md** for detailed instructions
- Read **FEATURES.md** for feature guide
- See **DEVELOPMENT.md** for technical details
- Review error messages in terminal

## 🎨 Customize Your Experience

Want to change colors? Edit `static/css/style.css`:
```css
:root {
    --honey-yellow: #FFC107;  /* Change to your color */
    --bee-black: #212529;     /* Change to your color */
}
```

## 🚀 Production Deployment

For production deployment, see **README.md** section on deployment.

Recommended platforms:
- Heroku (Easy)
- Railway (Easy)
- DigitalOcean (Medium)
- AWS (Advanced)

---

## ✨ You're All Set!

**Welcome to TaskNest - Where productivity meets organization! 🐝🍯**

Start creating tasks, setting reminders, and watch your productivity soar!

---

<div align="center">

**Made with 💛 for students who want to stay organized**

[Report Bug] | [Request Feature] | [View Demo]

</div>
