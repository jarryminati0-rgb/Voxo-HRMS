# 🐳 Install Docker Desktop - Simple Guide

## 📥 Quick Installation

### Method 1: Direct Download (Fastest)

1. **Open your browser** and go to: https://www.docker.com/products/docker-desktop/
2. **Click "Download for Windows"**
3. **Run the installer** when download completes
4. **Follow the setup wizard**:
   - ✅ Accept license agreement
   - ✅ Enable "Use WSL 2 instead of Hyper-V" (recommended)
   - ✅ Add shortcut to desktop
5. **Click "Install"** and wait for completion
6. **Restart your computer** when prompted

### Method 2: Command Line (If you prefer)

Open PowerShell as Administrator and run:
```powershell
winget install Docker.DockerDesktop --accept-source-agreements --accept-package-agreements
```

## 🚀 After Installation

### 1. Launch Docker Desktop
- Find "Docker Desktop" in Start Menu
- Click to launch (whale icon will appear in system tray)
- Wait for "Docker Desktop is running" message

### 2. Test Installation
```powershell
# Check if Docker is working
docker --version
docker-compose --version

# Test with hello world
docker run hello-world
```

### 3. Start Voxo HRMS
```powershell
# Navigate to your project
cd "C:\Users\dell\Desktop\Voxo_HRMS"

# Start everything with one command!
docker-compose up -d
```

## 🎯 What This Gives You

✅ **No Node.js needed** - Everything runs in containers  
✅ **No PostgreSQL installation** - Database runs in container  
✅ **No Redis setup** - Cache runs in container  
✅ **One command startup** - `docker-compose up -d`  
✅ **Consistent environment** - Works the same everywhere  

## 🌐 Access Your Application

After running `docker-compose up -d`:

- **🔗 Voxo HRMS API**: http://localhost:3001/api
- **📚 API Documentation**: http://localhost:3001/api/docs  
- **❤️ Health Check**: http://localhost:3001/health

## 🔑 Default Login

- **Email**: admin@voxo.com
- **Password**: admin123

## ⚡ Quick Commands

```powershell
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f backend

# Stop all services  
docker-compose down

# Restart everything
docker-compose restart
```

## 🔧 Troubleshooting

**"Docker daemon not running"**
→ Launch Docker Desktop app and wait for startup

**"Port 3001 already in use"**  
→ Stop other services using that port

**Permission errors**
→ Run PowerShell as Administrator

## 📱 Ready for Development

Once Docker is running your backend:

1. ✅ **Backend API** - Fully functional HRMS API
2. 📱 **Android App** - Ready to connect to this API  
3. 🌐 **Web Admin** - Can use this backend
4. 🚀 **CI/CD Pipeline** - Ready for APK/AAB generation

---

**🎯 Docker makes Voxo HRMS setup incredibly simple - no complex installations needed!**
