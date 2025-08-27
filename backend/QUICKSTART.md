# 🚀 Voxo HRMS Backend - Quick Start

## ⚡ Automatic Setup (Recommended)

Run this PowerShell script to automatically install and configure everything:

```powershell
# Run as Administrator for best results
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\setup.ps1
```

## 📋 Manual Setup (If automatic fails)

### Step 1: Install Node.js
1. Go to https://nodejs.org/
2. Download and install **LTS version (18.x or higher)**
3. Restart PowerShell

### Step 2: Install Database

**Option A: Using Docker (Easiest)**
```powershell
# Install PostgreSQL
docker run --name voxo-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=voxo_hrms -p 5432:5432 -d postgres:15

# Install Redis
docker run --name voxo-redis -p 6379:6379 -d redis:7
```

**Option B: Direct Installation**
- PostgreSQL: https://www.postgresql.org/download/windows/
- Redis: Use Docker or get from https://github.com/microsoftarchive/redis/releases

### Step 3: Setup Backend
```powershell
# Install dependencies
npm install

# Setup database
npm run db:generate
npm run db:migrate:dev
npm run db:seed

# Start development server
npm run start:dev
```

## 🌐 Access Your API

Once running, you can access:

- **🔗 API Base**: http://localhost:3001/api
- **📚 API Documentation**: http://localhost:3001/api/docs
- **❤️ Health Check**: http://localhost:3001/health

## 🔑 Login Credentials

Default admin credentials after seeding:

- **Email**: `admin@voxo.com`
- **Password**: `admin123`

## 🐳 Docker Alternative (Easiest)

If you have Docker installed, you can run everything with one command:

```powershell
# From the root Voxo_HRMS directory
cd ..
docker-compose up -d
```

This starts PostgreSQL, Redis, and the Backend API automatically!

## 📱 Test the HRMS API

You can test the API using the Swagger docs at http://localhost:3001/api/docs:

1. **Login**: POST `/api/auth/login` with admin credentials
2. **Get Employees**: GET `/api/employees`
3. **Mark Attendance**: POST `/api/attendance/checkin`
4. **Request Leave**: POST `/api/leave/requests`
5. **View Payroll**: GET `/api/payroll/records`

## 🔧 Troubleshooting

### Common Issues:

**"npm is not recognized"**
- Node.js not installed → Install from nodejs.org
- Restart PowerShell after installation

**"Cannot connect to database"** 
- PostgreSQL not running → Start PostgreSQL or Docker container
- Wrong credentials → Check .env file

**"Port already in use"**
- Change `API_PORT=3002` in .env file

**Permission errors**
- Run PowerShell as Administrator
- Check file permissions

## 🚀 Ready for Production

The backend includes:
- ✅ **Complete HRMS API** (33 database models)
- ✅ **Indian Payroll Compliance** (PF/ESI/PT/TDS)
- ✅ **JWT Authentication** with RBAC
- ✅ **Real-time Notifications** 
- ✅ **File Upload** support
- ✅ **Docker Production** build
- ✅ **CI/CD Pipeline** for Android APK/AAB generation

## 🔄 Next Steps

1. ✅ **Backend Ready** - API running on port 3001
2. 📱 **Setup Android App** - Connect to this backend
3. 🌐 **Setup Web Admin** - Create React admin console
4. 🚀 **Deploy & Generate APK** - Use CI/CD for signed builds

## 📞 Need Help?

1. Check the detailed **SETUP.md** guide
2. View API documentation at http://localhost:3001/api/docs
3. Check logs in the terminal for specific error messages
4. Ensure all services (PostgreSQL, Redis) are running

---

**🎯 Your Voxo HRMS Backend is ready to power the complete HR system with signed APK generation!**
