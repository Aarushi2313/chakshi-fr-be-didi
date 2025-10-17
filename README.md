# Chakshi - Legal Case Management Platform# Build trigger Wed Sep 24 06:31:04 PM IST 2025


A comprehensive legal case management platform built with React frontend and Node.js/TypeScript backend.

## 🏗️ Project Structure

```
chakshi-fr-be-didi/
├── backend/                    # Node.js + TypeScript Backend
│   ├── src/
│   │   ├── server.ts          # Server entry point
│   │   ├── app.ts             # Express app configuration
│   │   ├── modules/           # Feature modules
│   │   ├── services/          # Business logic services
│   │   ├── middleware/        # Express middleware
│   │   ├── config/            # Configuration files
│   │   ├── types/             # TypeScript type definitions
│   │   └── utils/             # Utility functions
│   ├── prisma/                # Database schema and migrations
│   ├── docker/                # Docker configuration
│   ├── scripts/               # Build and deployment scripts
│   ├── server/                # Legacy server files
│   ├── package.json           # Backend dependencies
│   ├── tsconfig.json          # TypeScript configuration
│   ├── jest.config.js         # Jest test configuration
│   ├── nodemon.json           # Nodemon configuration
│   ├── docker-compose.yml     # Docker compose configuration
│   └── .env.example           # Environment variables template
│
├── frontend/                   # React Frontend
│   ├── src/
│   │   ├── App.js             # Main app component
│   │   ├── index.js           # React entry point
│   │   ├── components/        # Shared components
│   │   ├── Admin/             # Admin panel components
│   │   ├── AdvocateComponents/ # Advocate-specific components
│   │   ├── AdvocatePages/     # Advocate pages
│   │   ├── ClerkComponents/   # Clerk-specific components
│   │   ├── StudentComponents/ # Student-specific components
│   │   ├── StudentPages/      # Student pages
│   │   ├── contexts/          # React contexts
│   │   ├── lib/               # Library code
│   │   └── styles/            # CSS/styling files
│   ├── public/                # Static assets
│   ├── package.json           # Frontend dependencies
│   ├── tailwind.config.js     # Tailwind CSS configuration
│   └── postcss.config.js      # PostCSS configuration
│
├── docs/                       # Documentation
│   ├── setup-guides/          # Setup and configuration guides
│   └── *.md                   # Various documentation files
│
├── package.json               # Root package.json for monorepo
├── .gitignore                 # Git ignore rules
└── README.md                  # This file
```

## 🚀 Getting Started

### Prerequisites

- Node.js >= 18.0.0
- npm >= 9.0.0
- PostgreSQL database
- Supabase account (for authentication)
- Razorpay account (for payments)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Aarushi2313/chakshi-fr-be-didi.git
   cd chakshi-fr-be-didi
   ```

2. **Install all dependencies**
   ```bash
   npm run install:all
   ```

   Or install separately:
   ```bash
   # Root dependencies
   npm install

   # Backend dependencies
   cd backend
   npm install

   # Frontend dependencies
   cd ../frontend
   npm install
   ```

3. **Configure environment variables**
   ```bash
   # Backend
   cd backend
   cp .env.example .env
   # Edit .env with your configuration
   ```

4. **Set up the database**
   ```bash
   cd backend
   npm run migrate
   npm run seed
   ```

### Development

Run both frontend and backend concurrently:
```bash
npm run dev
```

Or run them separately:

**Backend:**
```bash
npm run dev:backend
# Or
cd backend && npm run dev
```

**Frontend:**
```bash
npm run dev:frontend
# Or
cd frontend && npm start
```

### Building for Production

```bash
# Build both
npm run build

# Or build separately
npm run build:backend
npm run build:frontend
```

### Testing

```bash
# Run all tests
npm test

# Or test separately
npm run test:backend
npm run test:frontend
```

## 📚 Backend

### Technology Stack
- **Runtime:** Node.js with TypeScript
- **Framework:** Express.js
- **Database:** PostgreSQL with Prisma ORM
- **Authentication:** Supabase Auth + JWT
- **Payment:** Razorpay integration
- **API Documentation:** Swagger/OpenAPI
- **Testing:** Jest + Supertest

### Available Scripts
- `npm run dev` - Start development server with hot reload
- `npm run build` - Build TypeScript to JavaScript
- `npm start` - Start production server
- `npm run migrate` - Run database migrations
- `npm run seed` - Seed database with initial data
- `npm run db:studio` - Open Prisma Studio
- `npm test` - Run tests
- `npm run lint` - Lint code
- `npm run format` - Format code with Prettier

### API Documentation
Once the backend is running, API documentation is available at:
- `http://localhost:5000/api/docs` - Swagger UI

## 🎨 Frontend

### Technology Stack
- **Framework:** React 18
- **Routing:** React Router v6
- **Styling:** Tailwind CSS
- **Testing:** Jest + React Testing Library

### Available Scripts
- `npm start` - Start development server
- `npm run build` - Build for production
- `npm test` - Run tests

### User Roles
The application supports multiple user roles:
- **Admin** - Full system access
- **Advocate** - Lawyer/Attorney interface
- **Clerk** - Court clerk interface
- **Student** - Student/Intern interface

## 🐳 Docker Support

### Development
```bash
cd backend
npm run docker:dev
```

### Production
```bash
cd backend
npm run docker:prod
```

## 📖 Documentation

Comprehensive documentation is available in the `docs/` directory:
- Setup guides for Razorpay, environment configuration, backend implementation
- API testing guides
- Deployment guides
- Payment integration documentation

## 🔒 Security

- Helmet.js for HTTP header security
- Rate limiting on all endpoints
- JWT-based authentication
- Input validation with Joi
- CORS configuration

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License.

## 👥 Authors

Chakshi Team

## 🙏 Acknowledgments

- Supabase for authentication
- Razorpay for payment processing
- Prisma for database ORM

---

**Note:** This is a professional monorepo structure with clearly separated frontend and backend codebases.
