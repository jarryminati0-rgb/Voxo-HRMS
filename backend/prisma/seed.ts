import { PrismaClient } from '@prisma/client';
import * as bcrypt from 'bcrypt';

const prisma = new PrismaClient();

async function main() {
  console.log('🌱 Starting database seeding...');

  // Create default roles
  const adminRole = await prisma.role.upsert({
    where: { name: 'Admin' },
    update: {},
    create: {
      name: 'Admin',
      description: 'Full system access',
      isActive: true,
    },
  });

  const hrRole = await prisma.role.upsert({
    where: { name: 'HR Manager' },
    update: {},
    create: {
      name: 'HR Manager',
      description: 'HR operations access',
      isActive: true,
    },
  });

  const employeeRole = await prisma.role.upsert({
    where: { name: 'Employee' },
    update: {},
    create: {
      name: 'Employee',
      description: 'Standard employee access',
      isActive: true,
    },
  });

  // Create default organization
  const organization = await prisma.organization.upsert({
    where: { id: 'default-org' },
    update: {},
    create: {
      id: 'default-org',
      name: 'Voxo Demo Organization',
      email: 'admin@voxo.com',
      phone: '+91 9876543210',
      address: 'Mumbai, Maharashtra, India',
      website: 'https://voxo.com',
    },
  });

  // Create default location
  const location = await prisma.location.create({
    data: {
      organizationId: organization.id,
      name: 'Head Office',
      address: 'BKC, Mumbai',
      city: 'Mumbai',
      state: 'Maharashtra',
      country: 'India',
      postalCode: '400051',
      latitude: 19.0596,
      longitude: 72.8295,
      radius: 500, // 500 meters
    },
  });

  // Create default department
  const department = await prisma.department.create({
    data: {
      organizationId: organization.id,
      name: 'Information Technology',
      description: 'IT Department',
    },
  });

  // Create admin user
  const hashedPassword = await bcrypt.hash('admin123', 12);
  
  const adminUser = await prisma.user.upsert({
    where: { email: 'admin@voxo.com' },
    update: {},
    create: {
      email: 'admin@voxo.com',
      password: hashedPassword,
      isActive: true,
      profile: {
        create: {
          firstName: 'System',
          lastName: 'Administrator',
          timezone: 'Asia/Kolkata',
        },
      },
    },
    include: {
      profile: true,
    },
  });

  // Create admin employee profile
  const adminEmployee = await prisma.employee.create({
    data: {
      organizationId: organization.id,
      userId: adminUser.id,
      employeeId: 'EMP001',
      firstName: 'System',
      lastName: 'Administrator',
      email: 'admin@voxo.com',
      jobTitle: 'System Administrator',
      employmentType: 'FULL_TIME',
      hireDate: new Date(),
      salary: 100000,
      status: 'ACTIVE',
      departmentId: department.id,
      locationId: location.id,
      roleId: adminRole.id,
    },
  });

  // Create default leave types
  const leaveTypes = [
    {
      name: 'Annual Leave',
      description: 'Annual vacation leave',
      maxDaysPerYear: 21,
      isCarryForward: true,
      carryForwardLimit: 5,
    },
    {
      name: 'Sick Leave',
      description: 'Medical leave',
      maxDaysPerYear: 12,
      requiresApproval: false,
    },
    {
      name: 'Casual Leave',
      description: 'Personal casual leave',
      maxDaysPerYear: 12,
      maxConsecutiveDays: 3,
    },
    {
      name: 'Maternity Leave',
      description: 'Maternity leave for female employees',
      maxDaysPerYear: 182,
      requiresApproval: true,
    },
    {
      name: 'Paternity Leave',
      description: 'Paternity leave for male employees',
      maxDaysPerYear: 15,
      requiresApproval: true,
    },
  ];

  for (const leaveType of leaveTypes) {
    await prisma.leaveType.upsert({
      where: { name: leaveType.name },
      update: {},
      create: leaveType,
    });
  }

  // Create expense categories
  const expenseCategories = [
    { name: 'Travel', description: 'Travel and transportation expenses', maxAmount: 50000 },
    { name: 'Meals', description: 'Food and meal expenses', maxAmount: 5000 },
    { name: 'Office Supplies', description: 'Office equipment and supplies', maxAmount: 10000 },
    { name: 'Training', description: 'Training and certification expenses', maxAmount: 25000 },
    { name: 'Communication', description: 'Phone and internet expenses', maxAmount: 3000 },
  ];

  for (const category of expenseCategories) {
    await prisma.expenseCategory.upsert({
      where: { name: category.name },
      update: {},
      create: category,
    });
  }

  // Create Indian holidays for current year
  const currentYear = new Date().getFullYear();
  const holidays = [
    { name: 'New Year', date: new Date(currentYear, 0, 1) },
    { name: 'Republic Day', date: new Date(currentYear, 0, 26) },
    { name: 'Independence Day', date: new Date(currentYear, 7, 15) },
    { name: 'Gandhi Jayanti', date: new Date(currentYear, 9, 2) },
    { name: 'Diwali', date: new Date(currentYear, 10, 12), isOptional: false },
    { name: 'Christmas', date: new Date(currentYear, 11, 25) },
  ];

  for (const holiday of holidays) {
    await prisma.holiday.upsert({
      where: {
        name_date: {
          name: holiday.name,
          date: holiday.date,
        },
      },
      update: {},
      create: holiday,
    });
  }

  // Create system settings
  const systemSettings = [
    { key: 'app.name', value: 'Voxo HRMS', type: 'string', description: 'Application name', isPublic: true },
    { key: 'app.version', value: '1.0.0', type: 'string', description: 'Application version', isPublic: true },
    { key: 'company.currency', value: 'INR', type: 'string', description: 'Default currency' },
    { key: 'attendance.auto_checkout', value: 'true', type: 'boolean', description: 'Auto checkout employees' },
    { key: 'leave.auto_approve_sick', value: 'false', type: 'boolean', description: 'Auto approve sick leave' },
    { key: 'payroll.pf_rate', value: '0.12', type: 'number', description: 'PF contribution rate' },
    { key: 'payroll.esi_rate', value: '0.0075', type: 'number', description: 'ESI contribution rate' },
  ];

  for (const setting of systemSettings) {
    await prisma.systemSetting.upsert({
      where: { key: setting.key },
      update: {},
      create: setting,
    });
  }

  console.log('✅ Database seeding completed successfully!');
  console.log('📧 Admin credentials: admin@voxo.com / admin123');
}

main()
  .catch((e) => {
    console.error('❌ Error during seeding:', e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
