# The Sync - Quick Start Guide for Live Server

## 🚀 Option 1: Deploy to Render.com (Easiest - Free Tier)

### Step-by-Step:

1. **Create Render Account:**
   - Go to https://render.com/register
   - Sign up with GitHub

2. **Push Code to GitHub:**
   ```bash
   cd "C:\Users\Aureli\Desktop\The Sync"
   git init
   git add .
   git commit -m "Deploy The Sync"
   git branch -M main
   # Create a new repo on GitHub, then:
   git remote add origin https://github.com/YOUR_USERNAME/the-sync.git
   git push -u origin main
   ```

3. **Deploy on Render:**
   - Login to Render
   - Click "New +" → "Web Service"
   - Connect your GitHub repo
   - Configure:
     - **Name:** the-sync
     - **Runtime:** Python 3
     - **Build Command:** `pip install -r requirements.txt`
     - **Start Command:** `gunicorn thesync_project.wsgi:application`
   
4. **Add Database:**
   - Click "New +" → "PostgreSQL"
   - Name it: the-sync-db
   - Plan: Free
   - Copy the **Internal Database URL**

5. **Set Environment Variables:**
   In your web service settings, add:
   - `SECRET_KEY`: Get from https://djecrety.ir/
   - `DEBUG`: `False`
   - `ALLOWED_HOSTS`: `your-app-name.onrender.com`
   - `DATABASE_URL`: Paste the Internal Database URL

6. **Deploy:**
   - Click "Create Web Service"
   - Wait 3-5 minutes
   - Your app will be live at: `https://your-app-name.onrender.com`

7. **Create Superuser:**
   - Go to "Shell" tab in Render
   - Run: `python manage.py createsuperuser`
   - Set username/password

---

## 🚀 Option 2: Deploy to Railway.app (Fastest)

### Step-by-Step:

1. **Create Railway Account:**
   - Go to https://railway.app
   - Click "Login with GitHub"

2. **Push to GitHub** (same as Option 1)

3. **Deploy:**
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your repository
   - Railway auto-detects Django!

4. **Add Database:**
   - Click "New" → "Database" → "Add PostgreSQL"
   - Railway auto-configures everything

5. **Set Variables:**
   - Click on your service → "Variables"
   - Add:
     - `SECRET_KEY`: Generate new
     - `DEBUG`: `False`
     - `ALLOWED_HOSTS`: `${{ RAILWAY_PUBLIC_DOMAIN }}`

6. **Generate Domain:**
   - Settings → "Generate Domain"
   - Access your app!

---

## 🖥️ Option 3: Run Locally as Live Server

### Using Gunicorn (Production-like):

```bash
cd "C:\Users\Aureli\Desktop\The Sync"
.venv\Scripts\activate

# Collect static files
python manage.py collectstatic --noinput

# Run with Gunicorn
gunicorn thesync_project.wsgi:application --bind 0.0.0.0:8000
```

Access at: http://localhost:8000

### Using Django Development Server:

```bash
# Already running! Just keep it running
python manage.py runserver 0.0.0.0:8000
```

To access from other devices on your network:
- Find your IP: `ipconfig` (look for IPv4 Address)
- Access from other devices: `http://YOUR_IP:8000`

---

## 🌐 Option 4: Expose Local Server with ngrok

### Quick Public URL:

1. **Download ngrok:**
   - Go to https://ngrok.com/download
   - Download for Windows
   - Extract to a folder

2. **Run Django Server:**
   ```bash
   python manage.py runserver
   ```

3. **Expose with ngrok:**
   ```bash
   # In new terminal:
   ngrok http 8000
   ```

4. **Get Public URL:**
   - ngrok will show: `https://xyz123.ngrok.io`
   - Share this URL with anyone!
   - It tunnels to your local server

---

## ✅ Checklist After Deployment

- [ ] App loads successfully
- [ ] Can login/signup
- [ ] Dashboard displays
- [ ] AI Assistant works
- [ ] IoT dashboard accessible
- [ ] Admin panel at `/admin/`
- [ ] Static files load correctly
- [ ] Create superuser account

---

## 🔧 Troubleshooting

### Static Files Not Loading:
```bash
python manage.py collectstatic --noinput
```

### Database Error:
- Make sure DATABASE_URL is set
- Run migrations: `python manage.py migrate`

### Application Error:
- Check environment variables
- View logs on your platform
- Temporarily set DEBUG=True to see error

---

## 📊 What's Already Configured

✅ Production-ready settings
✅ Static file serving (WhiteNoise)
✅ Database configuration (PostgreSQL/SQLite)
✅ Security settings
✅ Gunicorn WSGI server
✅ Environment variable support
✅ requirements.txt with all dependencies

---

## 🎯 Recommended: Render.com

**Why?**
- ✅ Free tier (750 hours/month)
- ✅ Automatic HTTPS
- ✅ Easy GitHub integration
- ✅ Free PostgreSQL database
- ✅ Auto-deploy on git push
- ✅ Great for Django

**Deploy Time:** ~10 minutes

---

## 🆘 Need Help?

Your project is **100% ready to deploy**. All files are configured:
- ✅ requirements.txt
- ✅ Procfile
- ✅ runtime.txt
- ✅ Production settings
- ✅ Static file configuration

Just choose a platform and follow the steps above!
