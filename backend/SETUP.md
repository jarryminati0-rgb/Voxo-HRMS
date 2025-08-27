# Voxo HRMS Backend Setup Guide

## 🚀 Prerequisites Installation

### 1. Install Node.js (Required)

**Option A: Download from Official Website**
1. Go to https://nodejs.org/
2. Download the LTS version (18.x or higher)
3. Run the installer and follow the setup wizard
4. Restart your PowerShell/Command Prompt

**Option B: Using Chocolatey (if you have it)**
```powershell
choco install nodejs
```

**Option C: Using Winget (Windows Package Manager)**
```powershell
winget install OpenJS.NodeJS
```

### 2. Verify Installation
```powershell
node --version    # Should show v18.x.x or higher
npm --version     # Should show npm version
```

### 3. Install PostgreSQL

**Option A: Download PostgreSQL**
1. Go to https://www.postgresql.org/download/windows/
2. Download and install PostgreSQL 13+
3. Remember your password for the `postgres` user
4. Default port is 5432

**Option B: Using Docker (Easier)**
```powershell
docker run --name voxo-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=voxo_hrms -p 5432:5432 -d postgres:15
```

### 4. Install Redis

**Option A: Using Docker (Recommended)**
```powershell
docker run --name voxo-redis -p 6379:6379 -d redis:7
```

**Option B: Redis for Windows**
1. Download from https://github.com/microsoftarchive/redis/releases
2. Install and start Redis service

## 🛠️ Backend Setup Steps

### 1. Navigate to Backend Directory
```powershell
cd "C:\Users\dell\Desktop\Voxo_HRMS\backend"
```

### 2. Install Dependencies
```powershell
npm install
```

### 3. Setup Environment Variables
```powershell
# Copy the example environment file
copy .env.example .env

# Edit the .env file with your database credentials
notepad .env
```

**Update these values in .env:**
```env
# Database (adjust if needed)
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/voxo_hrms

# Redis (adjust if needed)  
REDIS_URL=redis://localhost:6379

# JWT Secret (change this!)
JWT_SECRET=your_super_secure_jwt_secret_key_here

# Other settings can remain as default for development
```

### 4. Generate Prisma Client
```powershell
npm run db:generate
```

### 5. Run Database Migrations
```powershell
npm run db:migrate:dev
```

### 6. Seed the Database
```powershell
npm run db:seed
```

### 7. Start Development Server
```powershell
npm run start:dev
```

## 🐳 Alternative: Docker Setup (Easiest)

If you have Docker installed, you can run everything with Docker Compose:

```powershell
# Navigate to the root project directory
cd "C:\Users\dell\Desktop\Voxo_HRMS"

# Start all services
docker-compose up -d
```

This will start:
- PostgreSQL database
- Redis cache
- Backend API server

## 🌐 Access Points

After successful setup:

- **API Base URL**: http://localhost:3001/api
- **API Documentation**: http://localhost:3001/api/docs
- **Health Check**: http://localhost:3001/health

## 📝 Default Login Credentials

After seeding the database:

- **Email**: admin@voxo.com
- **Password**: admin123
- **Role**: System Administrator

## 🔧 Troubleshooting

### Common Issues:

**1. "npm is not recognized"**
- Node.js is not installed or not in PATH
- Restart PowerShell after installing Node.js

**2. "Cannot connect to database"**
- PostgreSQL is not running
- Check connection string in .env file
- Verify database exists

**3. "Redis connection failed"**
- Redis is not running
- Check Redis URL in .env file

**4. "Permission denied"**
- Run PowerShell as Administrator
- Check file permissions

**5. "Port 3001 already in use"**
- Another service is using port 3001
- Change API_PORT in .env file

### Database Connection Issues:

**Check PostgreSQL is running:**
```powershell
# Test connection
psql -h localhost -U postgres -d voxo_hrms
```

**Create database manually if needed:**
```sql
CREATE DATABASE voxo_hrms;
```

### Reset Database (if needed):
```powershell
npm run db:reset
npm run db:seed
```

## 📊 Verify Setup

To verify everything is working:

1. **Check API Health**: http://localhost:3001/health
2. **View API Docs**: http://localhost:3001/api/docs
3. **Test Login** with admin credentials
4. **Check Database** with Prisma Studio:
   ```powershell
   npm run db:studio
   ```

## 🚀 Next Steps

Once the backend is running:

1. ✅ Backend API is ready for development
2. 🔄 Setup Android app to connect to this API
3. 🌐 Setup Web Admin to use this backend
4. 📱 Test API endpoints from mobile app

## 📞 Support

If you encounter issues:
1. Check the logs in the terminal
2. Verify environment variables
3. Ensure all services are running
4. Check firewall/antivirus settings

The backend is now ready to support the complete Voxo HRMS system including signed APK/AAB generation through the CI/CD pipeline!
