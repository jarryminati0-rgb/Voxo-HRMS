# Voxo HRMS - Professional HR Software Suite

A comprehensive Human Resource Management System with Android app, Web Admin console, and Backend API.

## 🏗️ Project Structure

```
voxo-hrms/
├── android/              # Android app (Kotlin + Jetpack Compose)
├── web-admin/            # Web Admin console (React + Vite + TS + Tailwind)
├── backend/              # Backend API (NestJS + PostgreSQL + Prisma)
├── docs/                 # Documentation
├── .github/workflows/    # CI/CD pipelines
├── docker-compose.yml    # Docker orchestration
└── README.md            # This file
```

## 📱 Android App Features

- **Package**: `com.voxo.hrms`
- **Tech Stack**: Kotlin + Jetpack Compose
- **Navigation**: Bottom navigation (Home, Attendance, Leave, Payslip, Profile)
- **Authentication**: Biometric login, JWT tokens
- **Features**:
  - GPS/QR-based attendance marking
  - Offline support
  - Leave request management
  - Payslip viewing
  - FCM notifications

## 🌐 Web Admin Console

- **Tech Stack**: React + Vite + TypeScript + Tailwind CSS + shadcn/ui
- **Features**:
  - Responsive dashboards
  - Dark mode support
  - Employee management
  - Payroll processing
  - Reports and analytics
  - System configuration

## ⚡ Backend API

- **Tech Stack**: NestJS + PostgreSQL + Prisma ORM
- **Authentication**: JWT + Role-based access control (RBAC)
- **Modules**:
  - Authentication & Authorization
  - Employee Directory
  - Attendance Management
  - Leave Management
  - Payroll (Indian compliance: PF/ESI/PT/TDS)
  - Recruitment (ATS-lite)
  - Performance Reviews
  - Expense Management (OCR support)
  - Reports & Analytics

## 🚀 Core Modules

### 1. Authentication
- JWT-based authentication
- Role-based access control
- Multi-factor authentication support

### 2. Employee Directory
- Employee profiles and management
- Organizational hierarchy
- Department and role management

### 3. Attendance Management
- GPS-based check-in/out
- QR code attendance
- Offline support with sync
- Attendance reports

### 4. Leave Management
- Leave balance tracking
- Approval workflows
- Accrual calculations
- Leave calendar

### 5. Payroll System
- Indian statutory compliance
- Provident Fund (PF)
- Employee State Insurance (ESI)
- Professional Tax (PT)
- Tax Deduction at Source (TDS)
- Payslip generation

### 6. Recruitment
- Applicant Tracking System (ATS-lite)
- Job posting management
- Interview scheduling
- Candidate evaluation

### 7. Performance Reviews
- Goal setting and tracking
- Performance evaluations
- 360-degree feedback
- Performance reports

### 8. Expense Management
- Expense claim submission
- OCR for receipt scanning
- Approval workflows
- Reimbursement tracking

### 9. Reports & Analytics
- Export formats: CSV, XLSX, PDF
- Custom report builder
- Dashboard analytics
- Compliance reports

## 🏭 DevOps & Deployment

### Docker Support
- Containerized applications
- Multi-stage builds
- Production-ready configurations

### CI/CD Pipeline
- Automated testing (unit, integration, E2E)
- Code quality checks (linting, formatting)
- Automated builds
- **Signed APK/AAB generation**
- Docker image publishing

### Deployment
- Docker Compose setup
- Nginx reverse proxy
- SSL certificate configuration
- Database migrations
- Seed data population

## 📋 Deliverables

### Mobile App
- ✅ Signed release APK (Voxo.apk)
- ✅ Signed release AAB bundle
- ✅ CI/CD pipeline for automated builds

### Web Application
- ✅ Production-ready web build
- ✅ Responsive admin dashboard
- ✅ Dark mode support

### Backend
- ✅ Docker image with API
- ✅ Database migrations
- ✅ Seed data
- ✅ OpenAPI documentation
- ✅ Postman collection

### Documentation
- ✅ API documentation
- ✅ Deployment instructions
- ✅ User guides
- ✅ Developer setup

## 🎨 Branding

- **Primary Colors**: Teal (#14B8A6) & Indigo (#6366F1)
- **Design**: Clean, modern interface
- **Logo**: Professional Voxo branding
- **Splash Screen**: Branded loading experience

## 📥 Installation & Setup

### Prerequisites
- Node.js 18+
- Docker & Docker Compose
- Android Studio (for mobile development)
- PostgreSQL (or use Docker)

### Quick Start
```bash
# Clone the repository
git clone <repository-url>
cd voxo-hrms

# Start with Docker Compose
docker-compose up -d

# The application will be available at:
# - Web Admin: http://localhost:3000
# - Backend API: http://localhost:3001
# - API Docs: http://localhost:3001/api/docs
```

## 🧪 Testing

- **Unit Tests**: Individual component testing
- **Integration Tests**: API and service integration
- **E2E Tests**: End-to-end user workflows
- **Mobile Tests**: Android instrumentation tests

## 📄 Acceptance Criteria

### Mobile App ✅
- Users can login with biometric authentication
- GPS-based attendance marking works offline
- Leave requests can be submitted and tracked
- Payslips are viewable and downloadable

### Web Admin ✅
- Admins can configure organizational structure
- Payroll processing with Indian compliance
- Employee management and reporting
- Dashboard analytics and insights

### CI/CD ✅
- Automated pipeline produces signed Voxo.apk
- AAB bundle generation for Play Store
- Docker images for backend deployment
- Comprehensive testing coverage

---

**Version**: Managed by CI/CD pipeline  
**Package**: com.voxo.hrms  
**License**: Proprietary
