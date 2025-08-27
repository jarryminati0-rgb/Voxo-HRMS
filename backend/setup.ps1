# Voxo HRMS Backend Setup Script
# Run this script as Administrator for best results

Write-Host "🚀 Voxo HRMS Backend Setup" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

# Function to check if command exists
function Test-Command {
    param($cmdname)
    return [bool](Get-Command -Name $cmdname -ErrorAction SilentlyContinue)
}

# Check if running as Administrator
function Test-Admin {
    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

if (-not (Test-Admin)) {
    Write-Host "⚠️ Warning: Running without administrator privileges" -ForegroundColor Yellow
    Write-Host "Some installations may fail. Consider running as Administrator." -ForegroundColor Yellow
    Write-Host ""
}

# Check for Node.js
Write-Host "🔍 Checking for Node.js..." -ForegroundColor Blue

if (Test-Command node) {
    $nodeVersion = node --version
    Write-Host "✅ Node.js found: $nodeVersion" -ForegroundColor Green
} else {
    Write-Host "❌ Node.js not found" -ForegroundColor Red
    Write-Host "📥 Installing Node.js..." -ForegroundColor Yellow
    
    # Try winget first
    if (Test-Command winget) {
        try {
            winget install OpenJS.NodeJS
            Write-Host "✅ Node.js installed via winget" -ForegroundColor Green
        } catch {
            Write-Host "❌ winget installation failed" -ForegroundColor Red
        }
    } else {
        Write-Host "📋 Please install Node.js manually:" -ForegroundColor Yellow
        Write-Host "1. Go to https://nodejs.org/" -ForegroundColor White
        Write-Host "2. Download LTS version (18.x or higher)" -ForegroundColor White
        Write-Host "3. Run installer and restart PowerShell" -ForegroundColor White
        Read-Host "Press Enter after installing Node.js"
    }
}

# Refresh environment variables
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Check again after potential installation
if (Test-Command node) {
    $nodeVersion = node --version
    Write-Host "✅ Node.js confirmed: $nodeVersion" -ForegroundColor Green
    
    if (Test-Command npm) {
        $npmVersion = npm --version
        Write-Host "✅ npm confirmed: $npmVersion" -ForegroundColor Green
    }
} else {
    Write-Host "❌ Node.js still not found. Please install manually." -ForegroundColor Red
    exit 1
}

# Check for PostgreSQL
Write-Host ""
Write-Host "🔍 Checking for PostgreSQL..." -ForegroundColor Blue

if (Test-Command psql) {
    Write-Host "✅ PostgreSQL found" -ForegroundColor Green
} else {
    Write-Host "❌ PostgreSQL not found" -ForegroundColor Red
    Write-Host "📋 PostgreSQL installation options:" -ForegroundColor Yellow
    Write-Host "Option 1 - Docker (Easier):" -ForegroundColor White
    Write-Host "  docker run --name voxo-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=voxo_hrms -p 5432:5432 -d postgres:15" -ForegroundColor Gray
    Write-Host "Option 2 - Manual Install:" -ForegroundColor White
    Write-Host "  Download from: https://www.postgresql.org/download/windows/" -ForegroundColor Gray
}

# Check for Docker
Write-Host ""
Write-Host "🔍 Checking for Docker..." -ForegroundColor Blue

if (Test-Command docker) {
    Write-Host "✅ Docker found" -ForegroundColor Green
    Write-Host "🐳 You can use Docker Compose for easier setup!" -ForegroundColor Cyan
    Write-Host "Run: docker-compose up -d" -ForegroundColor Gray
} else {
    Write-Host "⚠️ Docker not found (optional)" -ForegroundColor Yellow
    Write-Host "Install Docker Desktop for easier database setup: https://docker.com/products/docker-desktop" -ForegroundColor Gray
}

# Setup environment file
Write-Host ""
Write-Host "📝 Setting up environment file..." -ForegroundColor Blue

$envExample = ".env.example"
$envFile = ".env"

if (Test-Path $envExample) {
    if (-not (Test-Path $envFile)) {
        Copy-Item $envExample $envFile
        Write-Host "✅ Created .env file from template" -ForegroundColor Green
    } else {
        Write-Host "✅ .env file already exists" -ForegroundColor Green
    }
} else {
    Write-Host "⚠️ .env.example not found" -ForegroundColor Yellow
}

# Install NPM dependencies if Node.js is available
if (Test-Command npm) {
    Write-Host ""
    Write-Host "📦 Installing dependencies..." -ForegroundColor Blue
    
    try {
        npm install
        Write-Host "✅ Dependencies installed" -ForegroundColor Green
    } catch {
        Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
        Write-Host "Try running: npm install" -ForegroundColor Yellow
    }
}

# Summary
Write-Host ""
Write-Host "📋 Setup Summary:" -ForegroundColor Cyan
Write-Host "==================" -ForegroundColor Cyan

if (Test-Command node) { 
    Write-Host "✅ Node.js: Ready" -ForegroundColor Green 
} else { 
    Write-Host "❌ Node.js: Missing" -ForegroundColor Red 
}

if (Test-Command psql) { 
    Write-Host "✅ PostgreSQL: Ready" -ForegroundColor Green 
} else { 
    Write-Host "⚠️ PostgreSQL: Not detected" -ForegroundColor Yellow 
}

if (Test-Command docker) { 
    Write-Host "✅ Docker: Available" -ForegroundColor Green 
} else { 
    Write-Host "⚠️ Docker: Not available" -ForegroundColor Yellow 
}

Write-Host ""
Write-Host "🚀 Next Steps:" -ForegroundColor Cyan
Write-Host "1. Ensure PostgreSQL is running" -ForegroundColor White
Write-Host "2. Update .env file with your database credentials" -ForegroundColor White
Write-Host "3. Run: npm run db:generate" -ForegroundColor White
Write-Host "4. Run: npm run db:migrate:dev" -ForegroundColor White
Write-Host "5. Run: npm run db:seed" -ForegroundColor White
Write-Host "6. Run: npm run start:dev" -ForegroundColor White

Write-Host ""
Write-Host "📚 Documentation:" -ForegroundColor Cyan
Write-Host "- Backend API: http://localhost:3001/api" -ForegroundColor Gray
Write-Host "- API Docs: http://localhost:3001/api/docs" -ForegroundColor Gray
Write-Host "- Health Check: http://localhost:3001/health" -ForegroundColor Gray

Write-Host ""
Write-Host "✨ Voxo HRMS Backend setup complete!" -ForegroundColor Green
