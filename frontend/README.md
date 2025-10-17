# Chakshi Frontend

React frontend for Chakshi legal case management platform.

## Technology Stack

- **Framework:** React 18
- **Language:** JavaScript/JSX
- **Routing:** React Router v6
- **Styling:** Tailwind CSS
- **State Management:** React Context API
- **Testing:** Jest + React Testing Library
- **Build Tool:** React Scripts (Create React App)

## Project Structure

```
frontend/
├── src/
│   ├── App.js                     # Main application component
│   ├── index.js                   # Application entry point
│   ├── components/                # Shared components
│   ├── Admin/                     # Admin panel
│   │   ├── Dashboard.jsx
│   │   ├── Users.jsx
│   │   └── Settings.jsx
│   ├── AdvocateComponents/        # Advocate components
│   │   ├── Navbar.jsx
│   │   └── Sidebar.jsx
│   ├── AdvocatePages/             # Advocate pages
│   │   ├── Dashboard.jsx
│   │   ├── Cases.jsx
│   │   ├── Clients.jsx
│   │   ├── Documents.jsx
│   │   └── Analytics.jsx
│   ├── ClerkComponents/           # Clerk components
│   │   ├── Dashboard.jsx
│   │   ├── CaseList.jsx
│   │   └── CaseDetails.jsx
│   ├── StudentComponents/         # Student components
│   ├── StudentPages/              # Student pages
│   ├── contexts/                  # React contexts
│   ├── lib/                       # Utility libraries
│   └── styles/                    # CSS files
└── public/                        # Static assets
    ├── index.html
    └── assets/
```

## Getting Started

### Prerequisites

- Node.js >= 18.0.0
- npm >= 9.0.0

### Installation

```bash
npm install
```

### Environment Setup

The frontend expects the backend API to be running at `http://localhost:5000` (configured via proxy in package.json).

To change this, update the `proxy` field in `package.json`:

```json
{
  "proxy": "http://your-backend-url:port"
}
```

### Development

```bash
npm start
```

The application will open at `http://localhost:3000`

### Building for Production

```bash
npm run build
```

This creates an optimized production build in the `build/` directory.

## Available Scripts

- `npm start` - Start development server with hot reload
- `npm run build` - Build for production
- `npm test` - Run tests in interactive watch mode
- `npm run eject` - Eject from Create React App (one-way operation)

## User Roles & Features

### Admin
- User management
- System settings
- Analytics dashboard
- Full access to all features

### Advocate (Lawyer)
- Case management
- Client management
- Document handling
- Hearing scheduling
- Contract analysis
- Legal research
- Analytics and reporting

### Clerk
- Case list viewing
- Case details
- Document management
- SMS notifications
- Quick actions

### Student
- Limited case access
- Learning resources
- Document viewing
- Research tools

## Styling

This project uses **Tailwind CSS** for styling. Configuration is in `tailwind.config.js`.

### Customizing Styles

Edit `src/index.css` or component-specific CSS files to customize styles.

## State Management

The application uses React Context API for state management. Contexts are located in `src/contexts/`:

- **AuthContext** - User authentication state
- **CaseContext** - Case management state
- **NotificationContext** - Notifications state

## Testing

```bash
# Run tests
npm test

# Run tests with coverage
npm test -- --coverage
```

## Routing

The application uses React Router v6 for routing. Main routes:

- `/` - Landing page
- `/login` - Login page
- `/admin/*` - Admin dashboard
- `/advocate/*` - Advocate dashboard
- `/clerk/*` - Clerk dashboard
- `/student/*` - Student dashboard

## API Integration

The frontend communicates with the backend API. API calls are typically made using the Fetch API or Axios.

Example API service structure in `src/lib/api/`:

```javascript
// Example: casesApi.js
export const getCases = async () => {
  const response = await fetch('/api/cases');
  return response.json();
};
```

## Component Guidelines

### Naming Conventions
- Use PascalCase for component files (e.g., `Dashboard.jsx`)
- Use camelCase for utility functions
- Use UPPER_CASE for constants

### Component Structure
```jsx
import React from 'react';

const ComponentName = ({ prop1, prop2 }) => {
  // Component logic
  
  return (
    <div>
      {/* JSX */}
    </div>
  );
};

export default ComponentName;
```

## Building for Production

### Optimization
The production build is optimized with:
- Minification
- Code splitting
- Tree shaking
- Asset optimization

### Deployment

After building, deploy the `build/` directory to your hosting service:

```bash
npm run build
# Deploy the build/ folder
```

## Contributing

Please read the main repository CONTRIBUTING.md for details on our code of conduct and development process.

## License

MIT License - see LICENSE file for details
