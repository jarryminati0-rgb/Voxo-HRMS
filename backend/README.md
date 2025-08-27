# Voxo HRMS Backend API

Professional HR Management System Backend built with NestJS, PostgreSQL, and Prisma.

## 🏗️ Architecture

- **Framework**: NestJS (Node.js)
- **Database**: PostgreSQL with Prisma ORM
- **Authentication**: JWT with Role-Based Access Control (RBAC)
- **Cache**: Redis
- **File Upload**: Multer with local/cloud storage
- **Background Jobs**: Bull Queue
- **Email**: Nodemailer with Handlebars templates
- **Documentation**: Swagger/OpenAPI

## 📋 Features

### Core HRMS Modules
- 🔐 **Authentication & Authorization** - JWT + RBAC
- 👥 **Employee Management** - Complete employee lifecycle
- ⏰ **Attendance Tracking** - GPS/QR/Biometric with offline support
- 🏖️ **Leave Management** - Accruals, approvals, workflows
- 💰 **Payroll System** - Indian statutory compliance (PF/ESI/PT/TDS)
- 📊 **Performance Reviews** - Goals, evaluations, 360° feedback
- 🎯 **Recruitment (ATS)** - Job postings, applications, interviews
- 💸 **Expense Management** - OCR receipts, approval workflows
- 📈 **Reports & Analytics** - Exportable reports (CSV/XLSX/PDF)
- 🔔 **Notifications** - Email/Push notifications via FCM

### Technical Features
- ✅ Complete REST API with OpenAPI documentation
- ✅ Real-time notifications via WebSockets
- ✅ Background job processing
- ✅ File upload and management
- ✅ Audit logging and security
- ✅ Rate limiting and validation
- ✅ Health checks and monitoring
- ✅ Docker containerization

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- PostgreSQL 13+
- Redis 6+
- Docker (optional)

### Installation

1. **Install dependencies**:
   ```bash
   npm install
   ```

2. **Configure environment**:
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

3. **Setup database**:
   ```bash
   # Generate Prisma client
   npm run db:generate
   
   # Run migrations
   npm run db:migrate:dev
   
   # Seed database
   npm run db:seed
   ```

4. **Start development server**:
   ```bash
   npm run start:dev
   ```

The API will be available at:
- **API**: http://localhost:3001/api
- **Documentation**: http://localhost:3001/api/docs
- **Health Check**: http://localhost:3001/health

## 🐳 Docker Development

```bash
# Build and run with Docker Compose
docker-compose up -d

# View logs
docker-compose logs -f backend

# Access container
docker-compose exec backend sh
```

## 📁 Project Structure

```
backend/
├── src/
│   ├── modules/              # Feature modules
│   │   ├── auth/            # Authentication & authorization
│   │   ├── users/           # User management
│   │   ├── employees/       # Employee management
│   │   ├── attendance/      # Attendance tracking
│   │   ├── leave/           # Leave management
│   │   ├── payroll/         # Payroll processing
│   │   ├── performance/     # Performance management
│   │   ├── recruitment/     # Recruitment & hiring
│   │   ├── expenses/        # Expense management
│   │   ├── reports/         # Reports & analytics
│   │   └── notifications/   # Notification system
│   ├── shared/              # Shared services
│   │   ├── prisma/         # Database service
│   │   ├── logger/         # Logging service
│   │   ├── mail/           # Email service
│   │   ├── file-upload/    # File handling
│   │   └── notification/   # Push notifications
│   ├── common/              # Common utilities
│   │   ├── guards/         # Auth guards
│   │   ├── interceptors/   # Request/response interceptors
│   │   ├── filters/        # Exception filters
│   │   └── decorators/     # Custom decorators
│   ├── config/              # Configuration files
│   ├── main.ts             # Application entry point
│   └── app.module.ts       # Root module
├── prisma/
│   ├── schema.prisma       # Database schema
│   ├── seed.ts            # Database seeding
│   └── migrations/        # Database migrations
├── test/                   # Test files
├── templates/              # Email templates
├── uploads/                # File uploads
├── logs/                   # Application logs
└── Dockerfile             # Container configuration
```

## 🔧 Available Scripts

```bash
# Development
npm run start:dev          # Start in watch mode
npm run start:debug        # Start in debug mode

# Building
npm run build             # Build for production
npm run start:prod        # Start production build

# Database
npm run db:generate       # Generate Prisma client
npm run db:push          # Push schema changes
npm run db:migrate:dev    # Run dev migrations
npm run db:migrate        # Run production migrations
npm run db:seed          # Seed database
npm run db:studio        # Open Prisma Studio
npm run db:reset         # Reset database

# Testing
npm run test             # Run unit tests
npm run test:watch       # Run tests in watch mode
npm run test:cov         # Run tests with coverage
npm run test:e2e         # Run e2e tests

# Code Quality
npm run lint             # Run ESLint
npm run format           # Format code with Prettier
```

## 🌍 Environment Variables

Key environment variables (see `.env.example` for complete list):

```env
# Application
NODE_ENV=development
API_PORT=3001

# Database
DATABASE_URL=postgresql://user:password@localhost:5432/voxo_hrms

# Authentication
JWT_SECRET=your_jwt_secret
JWT_EXPIRES_IN=1d

# Redis
REDIS_URL=redis://localhost:6379

# Email
SMTP_HOST=smtp.gmail.com
SMTP_USER=noreply@voxo.com
SMTP_PASS=your_password

# File Upload
MAX_FILE_SIZE=10485760
UPLOAD_PATH=./uploads

# Indian Payroll Compliance
PF_ENABLED=true
ESI_ENABLED=true
PT_ENABLED=true
TDS_ENABLED=true
```

## 📚 API Documentation

### Authentication
```bash
POST /api/auth/login       # User login
POST /api/auth/register    # User registration
POST /api/auth/refresh     # Refresh token
POST /api/auth/logout      # User logout
```

### Employees
```bash
GET    /api/employees      # List employees
POST   /api/employees      # Create employee
GET    /api/employees/:id  # Get employee
PUT    /api/employees/:id  # Update employee
DELETE /api/employees/:id  # Delete employee
```

### Attendance
```bash
GET    /api/attendance           # List attendance records
POST   /api/attendance/checkin   # Check in
POST   /api/attendance/checkout  # Check out
GET    /api/attendance/my        # My attendance
```

### Leave Management
```bash
GET    /api/leave/requests       # List leave requests
POST   /api/leave/requests       # Create leave request
PUT    /api/leave/requests/:id   # Update leave request
GET    /api/leave/balance        # Get leave balance
```

### Payroll
```bash
GET    /api/payroll/cycles       # List payroll cycles
POST   /api/payroll/cycles       # Create payroll cycle
GET    /api/payroll/records      # List payroll records
GET    /api/payroll/payslip/:id  # Download payslip
```

For complete API documentation, visit http://localhost:3001/api/docs

## 🔒 Security Features

- JWT authentication with refresh tokens
- Role-based access control (RBAC)
- Request rate limiting
- Input validation and sanitization
- SQL injection prevention
- CORS configuration
- Helmet security headers
- File upload restrictions
- Audit logging

## 📊 Indian Payroll Compliance

### Supported Statutory Components
- **Provident Fund (PF)**: 12% employee + 12% employer contribution
- **Employee State Insurance (ESI)**: 0.75% employee + 3.25% employer
- **Professional Tax (PT)**: State-wise rates supported
- **Tax Deduction at Source (TDS)**: Income tax calculation

### Supported States
- Maharashtra, Gujarat, Karnataka, Andhra Pradesh, West Bengal
- Configurable rates and thresholds per state

## 🧪 Testing

```bash
# Unit tests
npm run test

# E2E tests
npm run test:e2e

# Test coverage
npm run test:cov
```

## 📈 Monitoring & Health

- **Health Check**: `/health` endpoint
- **Metrics**: Built-in performance metrics
- **Logging**: Winston with rotation
- **Error Tracking**: Structured error logging

## 🚀 Deployment

### Docker Production

```bash
# Build production image
docker build -t voxo-hrms-backend .

# Run container
docker run -p 3001:3001 voxo-hrms-backend
```

### Manual Deployment

```bash
# Build for production
npm run build

# Run migrations
npm run db:migrate

# Start production server
npm run start:prod
```

## 📝 Default Credentials

After running `npm run db:seed`:

- **Email**: admin@voxo.com
- **Password**: admin123
- **Role**: System Administrator

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

---

**Built with ❤️ by the Voxo Team**
