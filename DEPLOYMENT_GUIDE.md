# The Sync - Deployment Guide

## 🚀 Deployment Options

### Option 1: Deploy to Render.com (Recommended - Free Tier Available)

#### Prerequisites:
- GitHub account
- Render.com account (free)

#### Steps:

1. **Push to GitHub:**
```bash
cd "C:\Users\Aureli\Desktop\The Sync"
git init
git add .
git commit -m "Initial commit - The Sync AI/IoT Platform"
git branch -M main
git remote add origin https://github.com/yourusername/the-sync.git
git push -u origin main
```

2. **Create Render Account:**
   - Go to https://render.com
   - Sign up with GitHub

3. **Create Web Service:**
   - Click "New +" → "Web Service"
   - Connect your GitHub repository
   - Configure:
     - **Name:** the-sync
     - **Environment:** Python 3
     - **Build Command:** `pip install -r requirements.txt`
     - **Start Command:** `gunicorn thesync_project.wsgi:application`
     - **Plan:** Free

4. **Add Environment Variables:**
   - `SECRET_KEY`: Generate at https://djecrety.ir/
   - `DEBUG`: `False`
   - `ALLOWED_HOSTS`: `your-app-name.onrender.com`
   - `DATABASE_URL`: (Render provides PostgreSQL)

5. **Create PostgreSQL Database:**
   - Click "New +" → "PostgreSQL"
   - Connect to your web service
   - Copy the Internal Database URL to `DATABASE_URL` env var

6. **Deploy:**
   - Click "Create Web Service"
   - Wait for deployment (~5 minutes)
   - Access at: `https://your-app-name.onrender.com`

---

### Option 2: Deploy to Railway.app (Easy, Free Tier)

#### Steps:

1. **Create Railway Account:**
   - Go to https://railway.app
   - Sign up with GitHub

2. **Deploy from GitHub:**
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your repository
   - Railway auto-detects Django

3. **Add Database:**
   - Click "Add Plugin" → "PostgreSQL"
   - Railway auto-configures `DATABASE_URL`

4. **Set Environment Variables:**
   - `SECRET_KEY`: Generate new key
   - `DEBUG`: `False`
   - `ALLOWED_HOSTS`: `${{ RAILWAY_PUBLIC_DOMAIN }}`

5. **Generate Domain:**
   - Go to Settings → Generate Domain
   - Access your app at the generated URL

---

### Option 3: Deploy to Heroku (Popular, Paid Plans)

#### Prerequisites:
- Heroku CLI installed
- Heroku account

#### Steps:

1. **Login to Heroku:**
```bash
heroku login
```

2. **Create App:**
```bash
cd "C:\Users\Aureli\Desktop\The Sync"
heroku create the-sync-app
```

3. **Add PostgreSQL:**
```bash
heroku addons:create heroku-postgresql:mini
```

4. **Set Environment Variables:**
```bash
heroku config:set SECRET_KEY="your-secret-key"
heroku config:set DEBUG=False
heroku config:set ALLOWED_HOSTS="the-sync-app.herokuapp.com"
```

5. **Deploy:**
```bash
git push heroku main
```

6. **Run Migrations:**
```bash
heroku run python manage.py migrate
heroku run python manage.py createsuperuser
```

7. **Open App:**
```bash
heroku open
```

---

### Option 4: Deploy to PythonAnywhere (Beginner-Friendly)

#### Steps:

1. **Create Account:**
   - Go to https://www.pythonanywhere.com
   - Sign up (free tier available)

2. **Upload Code:**
   - Use "Files" tab to upload your project
   - Or clone from GitHub

3. **Create Virtual Environment:**
```bash
mkvirtualenv --python=/usr/bin/python3.11 thesync
pip install -r requirements.txt
```

4. **Configure Web App:**
   - Go to "Web" tab
   - Click "Add a new web app"
   - Choose "Manual configuration"
   - Select Python 3.11

5. **Configure WSGI:**
   - Edit WSGI configuration file:
```python
import sys
import os

path = '/home/yourusername/the-sync'
if path not in sys.path:
    sys.path.append(path)

os.environ['DJANGO_SETTINGS_MODULE'] = 'thesync_project.settings'

from django.core.wsgi import get_wsgi_application
application = get_wsgi_application()
```

6. **Set Environment Variables:**
   - Add to WSGI file or use .env

7. **Reload Web App:**
   - Click "Reload" button

---

### Option 5: Deploy to DigitalOcean App Platform

#### Steps:

1. **Create DigitalOcean Account:**
   - Go to https://cloud.digitalocean.com
   - Sign up

2. **Create App:**
   - Click "Create" → "Apps"
   - Connect GitHub repository
   - Select your repo

3. **Configure:**
   - DigitalOcean auto-detects Django
   - Add PostgreSQL database (managed)
   - Set environment variables

4. **Deploy:**
   - Click "Create Resources"
   - Wait for deployment

---

## 🔧 Production Settings Configuration

The project needs production-ready settings. Update `thesync_project/settings.py`:

### Required Changes:

1. **Install python-decouple:**
```bash
pip install python-decouple dj-database-url
```

2. **Update settings.py** (see PRODUCTION_SETTINGS.md)

3. **Collect Static Files:**
```bash
python manage.py collectstatic
```

---

## 📊 Database Options

### SQLite (Development Only)
- Already configured
- Not recommended for production

### PostgreSQL (Recommended)
- Most deployment platforms provide it
- Scalable and robust

### MySQL
- Alternative option
- Requires `mysqlclient` package

---

## 🔐 Security Checklist

- [ ] Change `SECRET_KEY` in production
- [ ] Set `DEBUG = False`
- [ ] Configure `ALLOWED_HOSTS`
- [ ] Use environment variables for secrets
- [ ] Enable HTTPS (most platforms provide SSL)
- [ ] Set up CSRF trusted origins
- [ ] Configure CORS if using API
- [ ] Regular security updates

---

## 🌐 Custom Domain Setup

### After Deployment:

1. **Purchase Domain:** (Namecheap, GoDaddy, Google Domains)

2. **Add CNAME Record:**
```
CNAME www your-app.platform.com
CNAME @ your-app.platform.com
```

3. **Update ALLOWED_HOSTS:**
```python
ALLOWED_HOSTS = ['yourdomain.com', 'www.yourdomain.com']
```

4. **Enable SSL:** (Usually automatic on modern platforms)

---

## 📈 Post-Deployment

### Create Superuser:
```bash
python manage.py createsuperuser
```

### Run Migrations:
```bash
python manage.py migrate
```

### Test Features:
- [ ] Login/Signup works
- [ ] Dashboard loads
- [ ] AI Assistant responds
- [ ] IoT devices can be registered
- [ ] Receipt upload works
- [ ] Admin panel accessible

---

## 💰 Cost Estimates

| Platform | Free Tier | Paid Plans |
|----------|-----------|------------|
| **Render** | ✅ Yes (750 hrs/month) | $7-$25/month |
| **Railway** | ✅ Yes ($5 credit) | $5-$20/month |
| **Heroku** | ❌ No longer free | $7-$25/month |
| **PythonAnywhere** | ✅ Yes (limited) | $5-$12/month |
| **DigitalOcean** | ❌ No | $12-$24/month |

---

## 🆘 Troubleshooting

### Static Files Not Loading:
```bash
python manage.py collectstatic --noinput
```

### Database Connection Error:
- Check `DATABASE_URL` environment variable
- Verify database credentials

### Server Error (500):
- Set `DEBUG=True` temporarily to see error
- Check logs on your platform
- Verify all environment variables set

### Migration Issues:
```bash
python manage.py migrate --run-syncdb
```

---

## 📞 Support

For deployment issues:
- Render Docs: https://render.com/docs
- Railway Docs: https://docs.railway.app
- Heroku Docs: https://devcenter.heroku.com

---

**Recommended:** Start with **Render.com** or **Railway.app** for easiest deployment with free tier.
