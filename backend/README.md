# Chakshi Backend

Node.js + TypeScript backend for Chakshi legal case management platform.

## Technology Stack

- **Runtime:** Node.js 18+
- **Language:** TypeScript
- **Framework:** Express.js
- **Database:** PostgreSQL with Prisma ORM
- **Authentication:** Supabase Auth + JWT
- **Payment Processing:** Razorpay
- **API Documentation:** Swagger/OpenAPI
- **Testing:** Jest + Supertest
- **Logging:** Winston
- **Validation:** Joi

## Project Structure

```
backend/
├── src/
│   ├── server.ts              # Application entry point
│   ├── app.ts                 # Express application setup
│   ├── modules/               # Feature modules
│   │   ├── auth/              # Authentication module
│   │   ├── cases/             # Case management
│   │   ├── clients/           # Client management
│   │   ├── documents/         # Document management
│   │   ├── hearings/          # Hearing scheduling
│   │   └── ...
│   ├── services/              # Business logic services
│   ├── middleware/            # Custom middleware
│   ├── config/                # Configuration files
│   ├── types/                 # TypeScript type definitions
│   └── utils/                 # Utility functions
├── prisma/
│   ├── schema.prisma          # Database schema
│   └── migrations/            # Database migrations
├── docker/                    # Docker configuration
├── scripts/                   # Utility scripts
└── __tests__/                 # Test files
```

## Getting Started

### Prerequisites

- Node.js >= 18.0.0
- PostgreSQL database
- Supabase account
- Razorpay account

### Installation

```bash
npm install
```

### Environment Setup

Copy the example environment file and configure it:

```bash
cp .env.example .env
```

Required environment variables:
- `DATABASE_URL` - PostgreSQL connection string
- `SUPABASE_URL` - Supabase project URL
- `SUPABASE_ANON_KEY` - Supabase anonymous key
- `JWT_SECRET` - Secret for JWT signing
- `RAZORPAY_KEY_ID` - Razorpay API key
- `RAZORPAY_KEY_SECRET` - Razorpay secret key

### Database Setup

```bash
# Generate Prisma client
npm run db:generate

# Run migrations
npm run migrate

# Seed database (optional)
npm run seed

# Open Prisma Studio to view data
npm run db:studio
```

### Development

```bash
npm run dev
```

The server will start at `http://localhost:5000`

### Building for Production

```bash
npm run build
npm start
```

## Available Scripts

- `npm run dev` - Start development server with hot reload
- `npm run build` - Build TypeScript to JavaScript
- `npm start` - Start production server
- `npm run migrate` - Run database migrations
- `npm run migrate:deploy` - Deploy migrations (production)
- `npm run seed` - Seed database
- `npm run db:generate` - Generate Prisma client
- `npm run db:studio` - Open Prisma Studio
- `npm test` - Run tests
- `npm run test:watch` - Run tests in watch mode
- `npm run test:coverage` - Generate test coverage report
- `npm run lint` - Lint code
- `npm run lint:fix` - Fix linting errors
- `npm run format` - Format code with Prettier
- `npm run docker:dev` - Run in Docker (development)
- `npm run docker:prod` - Run in Docker (production)

## API Documentation

Once running, access the API documentation at:
- **Swagger UI:** `http://localhost:5000/api/docs`
- **Health Check:** `http://localhost:5000/health`

## Testing

```bash
# Run all tests
npm test

# Watch mode
npm run test:watch

# Coverage report
npm run test:coverage
```

## Docker Support

### Development

```bash
docker-compose -f docker-compose.dev.yml up --build
```

### Production

```bash
docker-compose up --build
```

## Security Features

- **Helmet.js** - Security headers
- **Rate Limiting** - Prevents abuse
- **CORS** - Cross-origin resource sharing
- **JWT Authentication** - Secure authentication
- **Input Validation** - Joi schema validation
- **SQL Injection Protection** - Prisma ORM

## Contributing

Please read the main repository CONTRIBUTING.md for details on our code of conduct and development process.

## License

MIT License - see LICENSE file for details
