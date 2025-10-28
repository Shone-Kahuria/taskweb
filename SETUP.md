# TaskNest Setup and Run Instructions

## Quick Start Guide

### 1. Install PostgreSQL

**Windows:**
- Download from https://www.postgresql.org/download/windows/
- Run the installer
- Remember your postgres password

**Alternative: Use Docker**
```powershell
docker run --name tasknest-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=tasknest -p 5432:5432 -d postgres:13
```

### 2. Create Virtual Environment

```powershell
# Navigate to project directory
cd c:\Users\shone\Desktop\taskweb

# Create virtual environment
python -m venv venv

# Activate virtual environment
.\venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt
```

### 3. Configure Database

Create `.env` file:
```powershell
Copy-Item .env.example .env
```

Edit `.env` with your database credentials:
```
SECRET_KEY=your-super-secret-key-change-this
DATABASE_URL=postgresql://postgres:your_password@localhost:5432/tasknest
FLASK_APP=app.py
FLASK_ENV=development
```

### 4. Initialize Database

```powershell
# Option 1: Using Python
python -c "from app import app, db; app.app_context().push(); db.create_all(); print('Database created!')"

# Option 2: Using Flask shell
flask shell
>>> db.create_all()
>>> exit()
```

### 5. Run the Application

```powershell
python app.py
```

Open your browser to: http://localhost:5000

## Default Test Account (Optional)

You can create a test account through the registration page or use Python:

```python
python
>>> from app import app, db
>>> from models import User
>>> with app.app_context():
...     user = User(username='student', email='student@test.com', full_name='Test Student', class_name='Year 3')
...     user.set_password('password123')
...     db.session.add(user)
...     db.session.commit()
...     print('Test user created!')
>>> exit()
```

Login with:
- Username: `student`
- Password: `password123`

## Troubleshooting

### Database Connection Error
```
sqlalchemy.exc.OperationalError: could not connect to server
```
**Solution:** Make sure PostgreSQL is running:
```powershell
# Check if PostgreSQL is running
Get-Service -Name postgresql*

# Start PostgreSQL service
Start-Service postgresql-x64-13
```

### Port Already in Use
```
OSError: [WinError 10048] Only one usage of each socket address
```
**Solution:** Change port in app.py or kill the process using port 5000:
```powershell
# Find process using port 5000
netstat -ano | findstr :5000

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

### Module Not Found Error
```
ModuleNotFoundError: No module named 'flask'
```
**Solution:** Make sure virtual environment is activated and dependencies are installed:
```powershell
.\venv\Scripts\activate
pip install -r requirements.txt
```

## Development Tips

### Access PostgreSQL Database
```powershell
# Using psql
psql -U postgres -d tasknest

# View tables
\dt

# View users
SELECT * FROM users;

# View tasks
SELECT * FROM tasks;
```

### Reset Database
```powershell
python
>>> from app import app, db
>>> with app.app_context():
...     db.drop_all()
...     db.create_all()
...     print('Database reset!')
>>> exit()
```

### View Application Logs
- Check terminal/console where app is running
- Reminder notifications appear in console output

## Production Deployment

### Environment Variables for Production
```env
FLASK_ENV=production
SECRET_KEY=use-a-strong-random-key-here
DATABASE_URL=postgresql://user:pass@production-host/dbname
```

### Security Checklist
- [ ] Change SECRET_KEY to a strong random value
- [ ] Set FLASK_ENV=production
- [ ] Use HTTPS
- [ ] Set SESSION_COOKIE_SECURE=True
- [ ] Configure proper database credentials
- [ ] Enable PostgreSQL SSL
- [ ] Set up backup strategy
- [ ] Configure firewall rules

### Recommended Hosting Platforms
- **Heroku** - Easy deployment with PostgreSQL add-on
- **Railway** - Simple deployment with database included
- **AWS** - Elastic Beanstalk + RDS
- **DigitalOcean** - App Platform
- **PythonAnywhere** - For smaller projects

## Features to Explore

1. **Create Your First Task**
   - Click "New Task" button
   - Set deadline and priority
   - Automatic reminder will be created

2. **Track Progress**
   - Click "Progress" on any task
   - Update completion percentage
   - Add notes about your progress

3. **View Calendar**
   - See all tasks in monthly view
   - Color-coded by priority
   - Click to edit tasks

4. **Set Custom Reminders**
   - Go to Reminders page
   - Create reminders for important dates
   - Link to tasks or create standalone

5. **Monitor Dashboard**
   - View statistics
   - See upcoming deadlines
   - Track completion rate

## Support

For issues or questions:
1. Check troubleshooting section above
2. Review error messages in terminal
3. Check PostgreSQL logs
4. Verify all environment variables are set correctly

Happy task managing! 🐝
