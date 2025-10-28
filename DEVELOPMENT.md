# TaskNest Development Guide

## 🏗️ Architecture Overview

TaskNest follows a **layered architecture** pattern:

```
┌─────────────────────────────────────┐
│   Presentation Layer (UI/UX)       │
│   - HTML Templates                  │
│   - CSS Styling                     │
│   - JavaScript/AJAX                 │
└─────────────────────────────────────┘
              ↕
┌─────────────────────────────────────┐
│   Application Layer (Flask)         │
│   - Routes & Controllers            │
│   - Business Logic                  │
│   - Form Handling                   │
│   - Authentication                  │
└─────────────────────────────────────┘
              ↕
┌─────────────────────────────────────┐
│   Data Layer (SQLAlchemy)           │
│   - ORM Models                      │
│   - Database Queries                │
│   - Relationships                   │
└─────────────────────────────────────┘
              ↕
┌─────────────────────────────────────┐
│   Database Layer (PostgreSQL)       │
│   - Users Table                     │
│   - Tasks Table                     │
│   - Reminders Table                 │
│   - Progress Table                  │
└─────────────────────────────────────┘
```

## 📁 Project Structure Explained

```
taskweb/
│
├── app.py                     # Main application entry point
│   ├── Flask app initialization
│   ├── Database configuration
│   ├── Login manager setup
│   ├── APScheduler configuration
│   └── All route handlers
│
├── models.py                  # Database models (SQLAlchemy)
│   ├── User model
│   ├── Task model
│   ├── Reminder model
│   ├── Progress model
│   └── Exam model
│
├── forms.py                   # WTForms definitions
│   ├── RegistrationForm
│   ├── LoginForm
│   ├── TaskForm
│   ├── ReminderForm
│   └── ProgressForm
│
├── config.py                  # Configuration settings
│   └── Config class
│
├── init_db.py                 # Database utilities
│   ├── Initialize database
│   ├── Create test users
│   └── Reset database
│
├── requirements.txt           # Python dependencies
├── .env                       # Environment variables (not in git)
├── .env.example              # Environment template
├── .gitignore                # Git ignore rules
│
├── static/                    # Static files
│   └── css/
│       └── style.css         # Custom CSS (bee theme)
│
├── templates/                 # HTML templates (Jinja2)
│   ├── base.html             # Base template with navigation
│   ├── index.html            # Landing page
│   ├── login.html            # Login page
│   ├── register.html         # Registration page
│   ├── dashboard.html        # Main dashboard
│   ├── tasks.html            # Task list
│   ├── task_form.html        # Task create/edit
│   ├── progress.html         # Progress tracking
│   ├── reminders.html        # Reminder list
│   ├── reminder_form.html    # Reminder create
│   ├── calendar.html         # Calendar view
│   └── profile.html          # User profile
│
└── Documentation files
    ├── README.md             # Main documentation
    ├── SETUP.md              # Setup instructions
    ├── FEATURES.md           # Feature documentation
    ├── LICENSE               # MIT License
    ├── schema.sql            # Database schema reference
    ├── setup.ps1             # PowerShell setup script
    └── run.ps1               # PowerShell run script
```

## 🔧 Key Components

### 1. Application (`app.py`)

**Flask App Configuration:**
```python
app = Flask(__name__)
app.config.from_object(Config)
```

**Database Setup:**
```python
db.init_app(app)
```

**Authentication:**
```python
login_manager = LoginManager()
login_manager.init_app(app)
```

**Background Scheduler:**
```python
scheduler = BackgroundScheduler()
scheduler.add_job(func=check_reminders, trigger="interval", minutes=1)
```

### 2. Models (`models.py`)

**Key Relationships:**
- User → Tasks (one-to-many)
- User → Reminders (one-to-many)
- User → Progress (one-to-many)
- Task → Reminders (one-to-many)
- Task → Progress (one-to-many)

**Model Methods:**
```python
# User model
def set_password(self, password)
def check_password(self, password)

# Task model
def is_overdue(self)
def days_remaining(self)
```

### 3. Forms (`forms.py`)

**Form Validation:**
- Custom validators for username uniqueness
- Email format validation
- Password matching
- Required field validation

### 4. Templates

**Template Inheritance:**
```
base.html (navigation, footer, flash messages)
  ├── index.html
  ├── dashboard.html
  ├── tasks.html
  └── ...
```

**Jinja2 Features Used:**
- Template inheritance (`{% extends %}`)
- Blocks (`{% block %}`)
- Conditionals (`{% if %}`)
- Loops (`{% for %}`)
- URL generation (`{{ url_for() }}`)
- Flash messages (`get_flashed_messages()`)

## 🎨 Styling Guide

### Color Palette

```css
--honey-yellow: #FFC107    /* Primary yellow */
--honey-gold: #FFB300      /* Gold accent */
--honey-dark: #FFA000      /* Dark honey */
--bee-black: #212529       /* Main black */
--bee-dark: #1a1d20        /* Darker black */
--honeycomb-bg: #FFF8E1    /* Light background */
```

### CSS Classes

**Buttons:**
- `.btn-honey` - Primary yellow button
- `.btn-honey-outline` - Outlined yellow button

**Cards:**
- `.honeycomb-card` - Main card style with border
- `.task-card` - Task item card
- `.stat-card` - Statistics card

**Badges:**
- `.badge-honey` - Yellow badge
- `.badge-priority-high` - Red priority badge
- `.badge-priority-medium` - Orange priority badge
- `.badge-priority-low` - Green priority badge

**Progress:**
- `.progress-honey` - Progress bar container
- `.progress-bar-honey` - Progress bar fill

## 🔐 Security Features

### 1. Password Security
```python
from werkzeug.security import generate_password_hash, check_password_hash

# Hashing
password_hash = generate_password_hash(password)

# Verification
check_password_hash(password_hash, password)
```

### 2. CSRF Protection
```python
from flask_wtf import FlaskForm

# Forms automatically include CSRF token
{{ form.hidden_tag() }}
```

### 3. SQL Injection Prevention
```python
# ORM handles parameterization
User.query.filter_by(username=username).first()
```

### 4. XSS Prevention
```html
<!-- Jinja2 auto-escapes by default -->
{{ user_input }}  <!-- Safe -->
{{ user_input|safe }}  <!-- Dangerous - use carefully -->
```

### 5. Session Security
```python
app.config['SESSION_COOKIE_HTTPONLY'] = True
app.config['SESSION_COOKIE_SECURE'] = True  # HTTPS only
```

## 📊 Database Best Practices

### Indexes
```python
# Add indexes for frequently queried fields
db.Index('idx_user_username', User.username)
db.Index('idx_task_deadline', Task.deadline)
```

### Relationships
```python
# Lazy loading
tasks = db.relationship('Task', backref='owner', lazy='dynamic')

# Cascade delete
tasks = db.relationship('Task', cascade='all, delete-orphan')
```

### Queries
```python
# Efficient querying
Task.query.filter_by(user_id=current_user.id)\
    .filter(Task.deadline >= datetime.utcnow())\
    .order_by(Task.deadline.asc())\
    .limit(5).all()
```

## 🧪 Testing Guide

### Manual Testing Checklist

**Authentication:**
- [ ] Register new user
- [ ] Login with valid credentials
- [ ] Login with invalid credentials
- [ ] Logout
- [ ] Access protected routes without login

**Tasks:**
- [ ] Create new task
- [ ] Edit existing task
- [ ] Delete task
- [ ] Mark task as complete
- [ ] Filter tasks by status
- [ ] Filter tasks by category

**Progress:**
- [ ] Update task progress
- [ ] View progress history
- [ ] Progress affects task status

**Reminders:**
- [ ] Create custom reminder
- [ ] View upcoming reminders
- [ ] View past reminders
- [ ] Delete reminder
- [ ] Automatic reminder on task creation

**Calendar:**
- [ ] View tasks in calendar
- [ ] Switch between month/week/day views
- [ ] Click task to edit
- [ ] Color coding by priority

**Dashboard:**
- [ ] View statistics
- [ ] See upcoming tasks
- [ ] See overdue tasks
- [ ] Check completion rate

### Unit Testing (Future Enhancement)

```python
# Example test structure
import unittest
from app import app, db
from models import User, Task

class TaskTestCase(unittest.TestCase):
    def setUp(self):
        app.config['TESTING'] = True
        app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///:memory:'
        self.app = app.test_client()
        with app.app_context():
            db.create_all()
    
    def tearDown(self):
        with app.app_context():
            db.drop_all()
    
    def test_create_task(self):
        # Test task creation
        pass
```

## 🚀 Deployment Guide

### Development
```bash
python app.py
```

### Production with Gunicorn
```bash
pip install gunicorn
gunicorn -w 4 -b 0.0.0.0:5000 app:app
```

### Production with uWSGI
```bash
pip install uwsgi
uwsgi --http :5000 --wsgi-file app.py --callable app
```

### Environment Variables for Production
```env
FLASK_ENV=production
SECRET_KEY=strong-random-key
DATABASE_URL=postgresql://user:pass@host/db
```

### Heroku Deployment

1. Create `Procfile`:
```
web: gunicorn app:app
```

2. Create `runtime.txt`:
```
python-3.11.0
```

3. Deploy:
```bash
heroku create tasknest-app
heroku addons:create heroku-postgresql:hobby-dev
git push heroku main
heroku run python init_db.py init
```

## 🔄 Common Development Tasks

### Adding a New Model

1. Define model in `models.py`:
```python
class NewModel(db.Model):
    __tablename__ = 'new_models'
    id = db.Column(db.Integer, primary_key=True)
    # Add fields
```

2. Create database tables:
```bash
python init_db.py init
```

### Adding a New Route

1. Add route in `app.py`:
```python
@app.route('/new-route')
@login_required
def new_route():
    return render_template('new_template.html')
```

2. Create template in `templates/`:
```html
{% extends "base.html" %}
{% block content %}
<!-- Your content -->
{% endblock %}
```

### Adding a New Form

1. Define form in `forms.py`:
```python
class NewForm(FlaskForm):
    field1 = StringField('Label', validators=[DataRequired()])
    submit = SubmitField('Submit')
```

2. Use in route:
```python
form = NewForm()
if form.validate_on_submit():
    # Process form
    pass
```

## 🐛 Debugging Tips

### Enable Debug Mode
```python
app.run(debug=True)
```

### View SQL Queries
```python
app.config['SQLALCHEMY_ECHO'] = True
```

### Check Logs
```python
import logging
logging.basicConfig(level=logging.DEBUG)
```

### Flask Shell
```bash
flask shell
>>> from models import User
>>> User.query.all()
```

## 📈 Performance Optimization

1. **Database Indexes**: Add indexes to frequently queried columns
2. **Lazy Loading**: Use lazy='dynamic' for large relationships
3. **Query Optimization**: Use select_related to reduce queries
4. **Caching**: Consider Flask-Caching for static data
5. **CDN**: Use CDN for Bootstrap/jQuery in production

## 🎯 Best Practices

1. **Code Organization**: Keep related code together
2. **Naming Conventions**: Use clear, descriptive names
3. **Comments**: Add comments for complex logic
4. **Error Handling**: Use try-except blocks
5. **Validation**: Validate all user input
6. **Security**: Never trust user input
7. **Testing**: Test before deploying
8. **Version Control**: Commit often with clear messages
9. **Documentation**: Keep docs up to date
10. **Backups**: Regular database backups

## 🆘 Common Issues & Solutions

### Database Connection Error
```
Solution: Check PostgreSQL is running and credentials are correct
```

### Import Error
```
Solution: Activate virtual environment and install requirements
```

### Template Not Found
```
Solution: Check template name and location in templates/ folder
```

### Static Files Not Loading
```
Solution: Use url_for('static', filename='...')
```

### Session Not Working
```
Solution: Set SECRET_KEY in config
```

## 📚 Resources

- **Flask Documentation**: https://flask.palletsprojects.com/
- **SQLAlchemy Docs**: https://docs.sqlalchemy.org/
- **Bootstrap Docs**: https://getbootstrap.com/docs/
- **PostgreSQL Docs**: https://www.postgresql.org/docs/
- **Flask-Login Docs**: https://flask-login.readthedocs.io/

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Write tests
5. Submit pull request

---

**Happy Coding! 🐝💻**
