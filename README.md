# 🚀 The Sync - AI & IoT Business Management Platform

[![Django](https://img.shields.io/badge/Django-5.2.8-green.svg)](https://www.djangoproject.com/)
[![Python](https://img.shields.io/badge/Python-3.11-blue.svg)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A next-generation business management platform powered by AI and IoT technology. Automatically track expenses, predict cash flow, detect fraud, and monitor assets in real-time.

![The Sync Dashboard](https://via.placeholder.com/800x400/10b981/FFFFFF?text=The+Sync+Dashboard)

## ✨ Features

### 🤖 AI-Powered Features
- **AI Assistant Chatbot** - Natural language interface for financial queries
- **Cash Flow Prediction** - 6-month forecasting using machine learning
- **Fraud Detection** - Automatic anomaly detection and duplicate expense alerts
- **Receipt Scanner** - Upload receipts for automatic expense categorization
- **Smart Recommendations** - AI-generated business insights and cost optimization tips
- **Expense Automation** - Automatic categorization with confidence scoring

### 📡 IoT Integration
- **Real-time Device Monitoring** - Track status of connected sensors and devices
- **Inventory Management** - Automatic stock level updates from IoT scanners
- **GPS Vehicle Tracking** - Automated mileage expense creation (IRS standard rate)
- **POS Integration** - Real-time sales transaction recording
- **Smart Meter Support** - Automatic utility expense tracking
- **Environmental Sensors** - Temperature, humidity monitoring with alerts

### 💼 Core Business Tools
- **Dashboard** - Comprehensive overview of business financials
- **Invoice Management** - Create, track, and manage customer invoices
- **Expense Tracking** - Record income and expenses with categorization
- **Customer Management** - Maintain customer database with billing info
- **Plan Subscriptions** - Multi-tier subscription system for users
- **Admin Panel** - Full-featured Django admin for business owners

## 🎯 Screenshots

<table>
  <tr>
    <td><img src="https://via.placeholder.com/400x300/10b981/FFFFFF?text=AI+Assistant" alt="AI Assistant"/></td>
    <td><img src="https://via.placeholder.com/400x300/10b981/FFFFFF?text=IoT+Dashboard" alt="IoT Dashboard"/></td>
  </tr>
  <tr>
    <td><img src="https://via.placeholder.com/400x300/10b981/FFFFFF?text=Cash+Flow" alt="Cash Flow"/></td>
    <td><img src="https://via.placeholder.com/400x300/10b981/FFFFFF?text=Fraud+Alerts" alt="Fraud Alerts"/></td>
  </tr>
</table>

## 🚀 Quick Start

### Prerequisites
- Python 3.11+
- pip
- Virtual environment (recommended)

### Local Development

1. **Clone the repository:**
```bash
git clone https://github.com/yourusername/the-sync.git
cd the-sync
```

2. **Create virtual environment:**
```bash
python -m venv .venv
# Windows:
.venv\Scripts\activate
# Linux/Mac:
source .venv/bin/activate
```

3. **Install dependencies:**
```bash
pip install -r requirements.txt
```

4. **Set up environment variables:**
```bash
# Copy example env file
cp .env.example .env
# Edit .env with your settings
```

5. **Run migrations:**
```bash
python manage.py migrate
```

6. **Create superuser:**
```bash
python manage.py createsuperuser
```

7. **Collect static files:**
```bash
python manage.py collectstatic
```

8. **Run development server:**
```bash
python manage.py runserver
```

9. **Access the application:**
- Main app: http://localhost:8000
- Admin panel: http://localhost:8000/admin
- Login with superuser credentials

## 🌐 Deploy to Production

### Option 1: Render.com (Recommended - Free Tier)

See [QUICK_START_LIVE_SERVER.md](QUICK_START_LIVE_SERVER.md) for detailed steps.

**Quick Deploy:**
1. Push to GitHub
2. Connect to Render
3. Add PostgreSQL database
4. Set environment variables
5. Deploy! ✨

### Option 2: Railway.app

```bash
railway login
railway init
railway up
```

### Option 3: Heroku

```bash
heroku create
git push heroku main
heroku run python manage.py migrate
```

See [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) for all deployment options.

## 📦 Tech Stack

### Backend
- **Django 5.2.8** - Web framework
- **Python 3.11** - Programming language
- **Gunicorn** - WSGI HTTP Server
- **WhiteNoise** - Static file serving

### AI & Machine Learning
- **scikit-learn** - Machine learning algorithms
- **pandas** - Data analysis
- **numpy** - Numerical computing

### Database
- **SQLite** - Development database
- **PostgreSQL** - Production database (recommended)

### Frontend
- **HTML/CSS** - UI design
- **JavaScript** - Interactive features
- **Chart.js** - Data visualization

## 📁 Project Structure

```
the-sync/
├── main/                      # Main Django app
│   ├── models.py             # Database models (14 models)
│   ├── views.py              # View functions (23 views)
│   ├── urls.py               # URL routing
│   ├── admin.py              # Admin configuration
│   ├── ai_services.py        # AI/ML service classes
│   └── iot_services.py       # IoT device management
├── templates/                 # HTML templates
│   ├── base.html             # Base template
│   ├── ai_assistant.html     # AI chatbot interface
│   ├── cash_flow_prediction.html
│   ├── fraud_alerts.html
│   ├── iot_dashboard.html
│   └── ...
├── static/                    # Static files (CSS, JS, images)
│   └── style.css
├── thesync_project/          # Project settings
│   ├── settings.py           # Django settings
│   ├── urls.py               # Root URL config
│   └── wsgi.py               # WSGI application
├── requirements.txt          # Python dependencies
├── Procfile                  # Deployment config
├── runtime.txt               # Python version
├── .env.example              # Environment variables template
├── .gitignore               # Git ignore rules
└── manage.py                 # Django management script
```

## 🗄️ Database Models

### Core Models
- `User` - Django built-in user model
- `Plan` - Subscription plans
- `UserSubscription` - User plan associations
- `Customer` - Customer information
- `Invoice` - Invoice tracking
- `InvoiceItem` - Invoice line items
- `Expense` - Income/expense transactions

### AI/IoT Models
- `IoTDevice` - Connected devices
- `IoTData` - Time-series device data
- `CashFlowPrediction` - AI forecasts
- `AIRecommendation` - Business insights
- `FraudAlert` - Anomaly detections
- `InventoryItem` - Stock tracking
- `AIConversation` - Chatbot history

## 🔌 API Integration

### IoT Device API

Register a device:
```python
from main.iot_services import IoTDeviceManager

manager = IoTDeviceManager()
device = manager.register_device(user, {
    'device_id': 'SENSOR-001',
    'name': 'Warehouse Scanner',
    'device_type': 'inventory',
    'location': 'Main Warehouse'
})
# Returns device with API key
```

Send data from device:
```python
data_payload = {
    'type': 'stock_update',
    'value': {'sku': 'PROD-123', 'stock_level': 45}
}
manager.process_device_data(device, data_payload)
```

### AI Services API

Cash flow prediction:
```python
from main.ai_services import CashFlowPredictor

predictor = CashFlowPredictor()
predictions = predictor.predict_cash_flow(user, months=6)
```

Expense classification:
```python
from main.ai_services import ExpenseAutomation

automation = ExpenseAutomation()
category = automation.classify_expense("Uber to office", 25.50)
# Returns: 'travel'
```

## 🧪 Testing

Run tests:
```bash
python manage.py test
```

Check code coverage:
```bash
coverage run --source='.' manage.py test
coverage report
```

## 🔐 Security

- ✅ HTTPS enforcement in production
- ✅ CSRF protection enabled
- ✅ XSS protection headers
- ✅ SQL injection prevention (Django ORM)
- ✅ Secure password hashing
- ✅ Environment variable for secrets
- ✅ Content Security Policy headers

## 📊 Performance

- **Static file compression** with WhiteNoise
- **Database connection pooling**
- **Query optimization** with select_related/prefetch_related
- **Caching support** (Redis/Memcached ready)

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**The Sync Team**
- GitHub: [@yourusername](https://github.com/yourusername)
- Website: https://thesync.com

## 🙏 Acknowledgments

- Django framework and community
- scikit-learn contributors
- Chart.js for beautiful visualizations
- All open-source libraries used in this project

## 📞 Support

- **Documentation:** [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)
- **Quick Start:** [QUICK_START_LIVE_SERVER.md](QUICK_START_LIVE_SERVER.md)
- **Issues:** [GitHub Issues](https://github.com/yourusername/the-sync/issues)
- **Email:** support@thesync.com

## 🗺️ Roadmap

- [ ] OCR for receipt text extraction
- [ ] Mobile app (React Native)
- [ ] Real-time WebSocket updates
- [ ] Advanced ML models (LSTM, Random Forest)
- [ ] QuickBooks API integration
- [ ] Multi-currency support
- [ ] Email notifications
- [ ] 2FA authentication
- [ ] API documentation (Swagger)
- [ ] Automated testing suite

## ⭐ Star History

If you find this project useful, please consider giving it a star on GitHub!

---

**Made with ❤️ by The Sync Team**

Last Updated: November 22, 2025
Version: 2.0 (AI & IoT Edition)
