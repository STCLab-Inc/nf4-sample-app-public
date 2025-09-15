# Sample Web Project (Vanilla JS MPA)

A simple multi-page application (MPA) built with Vanilla JavaScript and Bootstrap 5, demonstrating navigation patterns and cross-environment compatibility.

## Project Overview

- Vanilla JavaScript (ES6+) with ES Module support
- Build tool: Vite 6.3+
- UI Framework: Bootstrap 5.3+ with Popper.js
- Node.js >= 18.19.0 (required)
- Yarn >= 1.22.0 as package manager
- Environment configuration with dotenv
- Cross-environment compatibility features
- Responsive design support (desktop and mobile)
- MPA (Multi-Page Application) architecture

## Features

- Main page with three navigation buttons
- Page transitions with configurable delay (via environment variables)
- Multiple navigation flows with section-based navigation
- Responsive layout using Bootstrap 5
- Environment compatibility checking
- Robust error handling and fallbacks
- Development and production build support

## Project Structure

```
sample-web-vanilla-js-mpa/
├── config/           # Configuration files
│   └── env.js        # Environment variable handling
├── css/              # CSS styles
│   └── styles.css    # Custom styles
├── js/               # JavaScript modules
│   ├── main.js       # Main page logic
│   └── navigation.js # Navigation utilities
├── pages/            # Page templates
│   ├── basic-control-function/
│   │   ├── index.html
│   │   └── script.js
│   ├── sectional-control-function/
│   │   ├── section1/ # First section
│   │   ├── section2/ # Second section
│   │   └── end/      # End page
│   └── basic-control-dynamic/
│       ├── index.html
│       └── script.js
├── .env              # Environment variables (optional)
├── check-env.js      # Environment compatibility checker
├── index.html        # Main page
├── package.json      # Package configuration with engine requirements
├── vite.config.js    # Vite configuration
└── README.md         # This file
```

## Getting Started


### Installation

```bash
# 1. Check your Node.js version (must be >= 18.19.0)
node --version

# 2. Check your Yarn version (must be >= 1.22.0)
yarn --version

# 3. Install dependencies
yarn install

# 4. Verify installation with environment check
yarn check-env
```

### Development

To start the development server:

```bash
# Start with automatic port (usually 5173)
yarn dev

# Or start with specific port (3000)
yarn dev:port
```

The application will be available at:
- Local: http://localhost:5173/
- Network: http://[your-ip]:5173/

### Building for Production

```bash
# Build for production
yarn build

# Preview production build
yarn preview
```

## Environment Configuration

### Environment Variables

The project supports the following environment variables:

| Variable | Description | Default | Example |
|----------|-------------|---------|---------|
| `NAVIGATION_DELAY` | Page transition delay in milliseconds | `1000` | `1500` |

### .env File Example

Create a `.env` file in the project root (optional):

```env
# Page transition delay (milliseconds)
NAVIGATION_DELAY=1500
```

## Troubleshooting

### Automated Diagnostics

First, run the environment checker to identify issues:

```bash
yarn check-env
```

This will check:
- ✅ Node.js version compatibility
- ✅ ES module support
- ✅ Required files presence
- ✅ Package.json configuration
- ✅ Dependency installation

### Cross-Environment Compatibility Issues

If you encounter errors like `SyntaxError: Cannot use import statement outside a module` or build failures:

#### 1. Node.js Version Check
```bash
# Check your Node.js version - must be >= 18.19.0
node --version

# If your version is too old, update Node.js
# Visit https://nodejs.org/ to download the latest LTS version
```

#### 2. Complete Clean Reinstall
```bash
# Clear all caches and reinstall
yarn cache clean
rm -rf node_modules yarn.lock
yarn install

# Verify with environment check
yarn check-env
```

#### 3. Missing Dependencies Issue
If you see `Could not resolve "@popperjs/core"` error:
```bash
# This should be automatically installed, but if not:
yarn add @popperjs/core bootstrap
```

#### 4. Alternative Package Manager
If Yarn continues to have issues, try npm:
```bash
# Remove Yarn files
rm yarn.lock

# Use npm instead
npm install
npm run dev
```

### Common Error Solutions

#### "Cannot use import statement outside a module"
- ✅ **Fixed**: Ensure Node.js >= 18.19.0
- ✅ **Fixed**: Package.json has `"type": "module"`
- ✅ **Fixed**: Proper ES module configuration

#### "Could not resolve @popperjs/core"
- ✅ **Fixed**: Added @popperjs/core dependency
- ✅ **Fixed**: Updated Bootstrap to specific version

#### "Module not found" errors
- Run `yarn install` to ensure all dependencies are installed
- Check file paths in import statements
- Run `yarn check-env` to verify setup

#### "Port already in use"
- Use `yarn dev:port` to use port 3000
- Kill existing process: `lsof -ti:5173 | xargs kill -9`

### Development Issues

#### Hot Module Replacement not working
- Restart the dev server: `Ctrl+C` then `yarn dev`
- Clear browser cache
- Check console for JavaScript errors

#### Bootstrap components not working
- Ensure @popperjs/core is installed
- Check browser console for errors
- Verify Bootstrap CSS and JS are loaded

## Scripts Reference

| Command | Description |
|---------|-------------|
| `yarn dev` | Start development server |
| `yarn dev:port` | Start development server on port 3000 |
| `yarn build` | Build for production |
| `yarn preview` | Preview production build |
| `yarn check-env` | Run environment compatibility check |

## Dependencies

### Production Dependencies
- **@popperjs/core** (^2.11.8) - Required by Bootstrap
- **bootstrap** (^5.3.0) - UI framework
- **dotenv** (^16.5.0) - Environment variable loading

### Development Dependencies
- **vite** (^6.3.1) - Build tool and dev server

## Browser Support

- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- ES2015+ support required

## License

This project is proprietary and confidential. Unauthorized copying of any files in this repository, via any medium, is strictly prohibited.

© 2025 STCLab. All rights reserved.

See the [LICENSE](../LICENSE) file for details. 