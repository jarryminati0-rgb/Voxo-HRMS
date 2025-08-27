# 🐳 Docker Setup for Voxo HRMS

## 🚀 Install Docker Desktop

### Option 1: Download Directly (Recommended)

1. **Go to Docker Desktop**: https://www.docker.com/products/docker-desktop/
2. **Click "Download for Windows"**
3. **Run the installer** (`Docker Desktop Installer.exe`)
4. **Follow the installation wizard**:
   - ✅ Enable WSL 2 integration (recommended)
   - ✅ Add shortcut to desktop
5. **Restart your computer** when prompted
6. **Launch Docker Desktop** from Start Menu or Desktop

### Option 2: Using Winget (Alternative)

```powershell
# Run as Administrator
winget install Docker.DockerDesktop --accept-source-agreements
```

### Option 3: Using Chocolatey (If you have it)

```powershell
# Run as Administrator
choco install docker-desktop
```

## 🔧 Post-Installation Setup

### 1. Verify Installation

After restarting and launching Docker Desktop:

```powershell
# Check Docker version
docker --version

# Check Docker Compose version
docker-compose --version

# Test Docker is running
docker run hello-world
```

### 2. Enable WSL 2 (Recommended)

If not already enabled during installation:

1. Open **Docker Desktop**
2. Go to **Settings** → **General**
3. ✅ Check **"Use WSL 2 based engine"**
4. Click **Apply & Restart**

## 🚀 Launch Voxo HRMS with Docker

Once Docker is installed and running:

### 1. Start All Services

```powershell
# Navigate to Voxo HRMS directory
cd "C:\Users\dell\Desktop\Voxo_HRMS"

# Start all services (PostgreSQL, Redis, Backend)
docker-compose up -d
```

### 2. Check Service Status

```powershell
# View running containers
docker-compose ps

# View logs
docker-compose logs -f backend
```

### 3. Access Your Services

- **🔗 Backend API**: http://localhost:3001/api
- **📚 API Documentation**: http://localhost:3001/api/docs
- **❤️ Health Check**: http://localhost:3001/health
- **🗄️ PostgreSQL**: localhost:5432
- **🔄 Redis**: localhost:6379

## 🛠️ Docker Commands for Voxo HRMS

### Basic Operations

```powershell
# Start all services
docker-compose up -d

# Stop all services
docker-compose down

# Restart services
docker-compose restart

# View logs
docker-compose logs backend
docker-compose logs postgres

# Access backend container
docker-compose exec backend sh

# Access database
docker-compose exec postgres psql -U voxo_user -d voxo_hrms
```

### Database Operations

```powershell
# Run database migrations
docker-compose exec backend npm run db:migrate

# Seed database
docker-compose exec backend npm run db:seed

# Open Prisma Studio
docker-compose exec backend npm run db:studio
```

### Development Workflow

```powershell
# Rebuild backend after code changes
docker-compose build backend
docker-compose up -d backend

# View real-time logs
docker-compose logs -f backend

# Reset everything (destructive!)
docker-compose down -v
docker-compose up -d
```

## 🔧 Troubleshooting

### Common Issues

**1. "Docker daemon is not running"**
- Launch Docker Desktop application
- Wait for it to fully start (whale icon in system tray)

**2. "WSL 2 installation is incomplete"**
- Update Windows to latest version
- Install WSL 2: `wsl --install`
- Restart computer

**3. "Port already in use"**
```powershell
# Check what's using port 3001
netstat -ano | findstr :3001

# Kill process using port
taskkill /PID <PID_NUMBER> /F
```

**4. "Cannot connect to database"**
```powershell
# Check if PostgreSQL container is running
docker-compose ps postgres

# Restart database container
docker-compose restart postgres
```

**5. Permission errors**
- Run PowerShell as Administrator
- Ensure Docker Desktop has proper permissions

### Reset Everything

If something goes wrong, you can reset everything:

```powershell
# Stop all containers
docker-compose down

# Remove all volumes (data will be lost!)
docker-compose down -v

# Remove all images
docker system prune -a

# Start fresh
docker-compose up -d
```

## 📊 System Requirements

- **Windows 10 64-bit**: Pro, Enterprise, or Education (Build 19041 or higher)
- **Windows 11 64-bit**: Home or Pro
- **RAM**: 4GB minimum (8GB recommended)
- **Storage**: 4GB free space
- **Virtualization**: Must be enabled in BIOS

## 🎯 Benefits of Docker Setup

✅ **No Node.js installation needed** - Everything runs in containers
✅ **Consistent environment** - Same setup on any machine
✅ **Easy database management** - PostgreSQL and Redis included
✅ **Quick startup** - One command launches everything
✅ **Easy cleanup** - Remove containers without affecting host

## 🚀 Next Steps After Docker Setup

1. ✅ **Docker Desktop installed and running**
2. 🐳 **Run**: `docker-compose up -d`
3. 🌐 **Access API**: http://localhost:3001/api/docs
4. 🔑 **Login**: admin@voxo.com / admin123
5. 📱 **Setup Android App** to connect to this API
6. 🚀 **Deploy and generate signed APK/AAB**

## 💡 Pro Tips

- **Keep Docker Desktop running** for development
- **Use `docker-compose logs -f backend`** to monitor API
- **Access database directly** with Prisma Studio
- **All data persists** between container restarts
- **Easy to share** - Same setup works on any developer machine

---

**🎯 With Docker, your Voxo HRMS backend will be running in minutes!**
