# 🚀 Voxo HRMS - Complete Installation Options

## 📋 Current Status

✅ **Project Structure**: Complete Voxo HRMS project created  
✅ **Backend Code**: NestJS + PostgreSQL + Prisma setup ready  
✅ **Docker Configuration**: docker-compose.yml configured  
✅ **CI/CD Pipeline**: GitHub Actions ready for APK/AAB generation  
⏳ **Runtime Environment**: Need Docker or Node.js to run  

## 🎯 Choose Your Installation Path

### Option 1: 🐳 Docker Setup (RECOMMENDED - Easiest)

**Why Docker?**
- ✅ No Node.js installation needed
- ✅ No PostgreSQL setup required  
- ✅ No Redis configuration needed
- ✅ One command starts everything
- ✅ Consistent across all machines

**Steps:**
1. **Install Docker Desktop**: https://www.docker.com/products/docker-desktop/
2. **Restart computer** after installation
3. **Launch Docker Desktop** (wait for startup)
4. **Run one command**:
   ```powershell
   docker-compose up -d
   ```

**Result**: Complete HRMS API running at http://localhost:3001/api

### Option 2: 📦 Node.js Setup (Manual but flexible)

**Steps:**
1. **Install Node.js**: https://nodejs.org/ (LTS version 18+)
2. **Install PostgreSQL**: https://www.postgresql.org/download/windows/
3. **Install Redis**: Use Docker or Windows version
4. **Setup backend**:
   ```powershell
   cd backend
   npm install
   npm run db:generate
   npm run db:migrate:dev
   npm run db:seed
   npm run start:dev
   ```

### Option 3: 🔄 Hybrid Approach

**Database via Docker + Node.js for development:**
1. **Install Node.js** only
2. **Run databases in Docker**:
   ```powershell
   # PostgreSQL
   docker run --name voxo-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=voxo_hrms -p 5432:5432 -d postgres:15
   
   # Redis  
   docker run --name voxo-redis -p 6379:6379 -d redis:7
   ```
3. **Run backend with Node.js**:
   ```powershell
   cd backend
   npm install && npm run db:generate && npm run db:migrate:dev && npm run db:seed && npm run start:dev
   ```

## 🏆 Recommended: Docker Installation

### Download Docker Desktop

**Direct Download** (Most reliable):
1. Go to: https://www.docker.com/products/docker-desktop/
2. Click "Download for Windows"
3. Run installer when download completes
4. Follow setup wizard (enable WSL 2)
5. Restart computer
6. Launch Docker Desktop

**Command Line** (If available):
```powershell
winget install Docker.DockerDesktop --accept-source-agreements --accept-package-agreements
```

### After Docker Installation

```powershell
# Verify Docker is working
docker --version
docker-compose --version

# Start Voxo HRMS
cd "C:\Users\dell\Desktop\Voxo_HRMS"
docker-compose up -d

# Check services are running
docker-compose ps

# View logs
docker-compose logs -f backend
```

## 🌐 What You'll Get

Once any installation option is complete:

### 🔗 API Endpoints
- **Base API**: http://localhost:3001/api
- **Documentation**: http://localhost:3001/api/docs
- **Health Check**: http://localhost:3001/health

### 🔑 Default Credentials
- **Email**: admin@voxo.com  
- **Password**: admin123

### 📊 Full HRMS Features
- ✅ **Authentication** with JWT + RBAC
- ✅ **Employee Management** with directory
- ✅ **Attendance Tracking** (GPS/QR ready)
- ✅ **Leave Management** with accruals
- ✅ **Payroll System** with Indian compliance
- ✅ **Performance Reviews** and goals
- ✅ **Recruitment** (ATS-lite)
- ✅ **Expense Management** with OCR support
- ✅ **Reports & Analytics** with exports

## 🚀 After Backend is Running

### Next Development Steps:

1. **✅ Backend Ready** - API fully functional
2. **📱 Android App** - Create Kotlin + Jetpack Compose app
3. **🌐 Web Admin** - Create React + TypeScript admin
4. **🔄 CI/CD Pipeline** - GitHub Actions for signed APK/AAB

### Test Your API:

Visit http://localhost:3001/api/docs and try:

1. **Login**: POST `/api/auth/login` 
   ```json
   {
     "email": "admin@voxo.com",
     "password": "admin123"
   }
   ```

2. **Get Employees**: GET `/api/employees`
3. **Mark Attendance**: POST `/api/attendance/checkin`
4. **Request Leave**: POST `/api/leave/requests`

## 🔧 Troubleshooting

### Docker Issues
- **"Docker daemon not running"** → Launch Docker Desktop app
- **"Port already in use"** → Stop conflicting services
- **WSL 2 errors** → Update Windows, install WSL 2

### Node.js Issues  
- **"npm not recognized"** → Install Node.js from nodejs.org
- **Database connection failed** → Check PostgreSQL is running
- **Permission errors** → Run as Administrator

### General Issues
- **Firewall blocking** → Allow Docker/Node.js through firewall
- **Antivirus interference** → Add project folder to exclusions

## 📞 Quick Support

**Installation stuck?** Check these files:
- `INSTALL_DOCKER.md` - Simple Docker guide
- `DOCKER_SETUP.md` - Detailed Docker instructions  
- `backend/QUICKSTART.md` - Node.js setup guide
- `backend/SETUP.md` - Comprehensive setup guide

## 🎯 Success Criteria

You'll know it's working when:
- ✅ http://localhost:3001/health returns OK
- ✅ http://localhost:3001/api/docs loads Swagger UI
- ✅ You can login with admin@voxo.com / admin123
- ✅ API endpoints return data

---

**🌟 Choose Docker for the fastest setup - your complete Voxo HRMS backend will be running in minutes!**
