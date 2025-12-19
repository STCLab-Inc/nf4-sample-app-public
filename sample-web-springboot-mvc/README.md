# Sample Web Project (Spring Boot MVC)

A multi-page application (MPA) built with Spring Boot, Thymeleaf, and Bootstrap 5, demonstrating server-side rendering and navigation patterns. This project provides the same functionality and design as the Vanilla JS MPA version but uses Spring Boot as the backend server.

## Project Overview

- **Backend**: Spring Boot 3.2+ (Java 17+)
- **Build Tool**: Gradle 8.5+
- **Template Engine**: Thymeleaf
- **UI Framework**: Bootstrap 5.3+ (CDN)
- **Java**: >= 17 (required)
- **Server**: Embedded Tomcat
- **Responsive design support** (desktop and mobile)
- **MPA (Multi-Page Application)** architecture with server-side rendering

## Features

- Main page with three navigation buttons
- Page transitions with configurable delay (via application.yml)
- Multiple navigation flows with section-based navigation
- Responsive layout using Bootstrap 5
- Server-side rendering with Thymeleaf templates
- Development and production build support
- Same design and layout as Vanilla JS MPA version

## Project Structure

```
sample-web-springboot-mvc/
├── src/
│   ├── main/
│   │   ├── java/com/stclab/sample/
│   │   │   ├── SampleWebApplication.java
│   │   │   ├── config/
│   │   │   │   └── WebConfig.java
│   │   │   └── controller/
│   │   │       ├── MainController.java
│   │   │       ├── BasicControlFunctionController.java
│   │   │       ├── SectionalControlFunctionController.java
│   │   │       └── BasicControlDynamicController.java
│   │   └── resources/
│   │       ├── application.yml
│   │       ├── static/
│   │       │   ├── css/
│   │       │   │   └── styles.css
│   │       │   └── js/
│   │       │       └── navigation.js
│   │       └── templates/
│   │           ├── index.html
│   │           ├── basic-control-function/
│   │           │   └── index.html
│   │           ├── basic-control-dynamic/
│   │           │   └── index.html
│   │           └── sectional-control-function/
│   │               ├── section1.html
│   │               ├── section2.html
│   │               └── end.html
│   └── test/
├── build.gradle
├── settings.gradle
├── gradlew
├── gradlew.bat
├── .gitignore
└── README.md
```

## Getting Started

### Prerequisites

- **Java 17 or higher** (required)
- **Gradle 8.5+** (or use the included Gradle wrapper)

### Installation

1. **Check your Java version**:
```bash
java -version
# Should be Java 17 or higher
```

2. **Clone or navigate to the project directory**:
```bash
cd sample-web-springboot-mvc
```

3. **Build the project** (Gradle wrapper will download Gradle automatically):
```bash
# On Linux/macOS
./gradlew build

# On Windows
gradlew.bat build
```

### Development

To start the development server:

```bash
# On Linux/macOS
./gradlew bootRun

# On Windows
gradlew.bat bootRun
```

The application will be available at:
- **Local**: http://localhost:8080/
- **Network**: http://[your-ip]:8080/

The server will automatically reload when you make changes to the code (thanks to Spring Boot DevTools).

### Building for Production

```bash
# Build JAR file
./gradlew build

# The JAR file will be created at:
# build/libs/sample-web-springboot-mvc-0.0.1-SNAPSHOT.jar

# Run the JAR
java -jar build/libs/sample-web-springboot-mvc-0.0.1-SNAPSHOT.jar
```

## Environment Configuration

### Application Configuration

The project uses `application.yml` for configuration:

```yaml
spring:
  application:
    name: sample-web-springboot-mvc
  
  thymeleaf:
    cache: false  # Set to true in production
    prefix: classpath:/templates/
    suffix: .html
  
server:
  port: 8080

app:
  navigation:
    delay: 1000  # Page transition delay in milliseconds
```

### Changing the Port

To change the server port, edit `src/main/resources/application.yml`:

```yaml
server:
  port: 3000  # Change to your desired port
```

### Navigation Delay

To change the page transition delay, edit `src/main/resources/application.yml`:

```yaml
app:
  navigation:
    delay: 1500  # Change to your desired delay in milliseconds
```

## Page Navigation Flows

The application provides three main navigation flows:

1. **Basic Control (Code-based Integration)**
   - Route: `/basic-control-function`
   - Simple single-page flow with return to main

2. **Section Control (Code-based Integration)**
   - Routes: `/sectional-control-function/section1` → `/section2` → `/end`
   - Multi-section flow with sequential navigation

3. **Basic Control (URL Triggered Integration)**
   - Route: `/basic-control-dynamic`
   - Single-page flow for URL-triggered scenarios

## Troubleshooting

### Java Version Issues

If you encounter errors related to Java version:

```bash
# Check your Java version
java -version

# Should show Java 17 or higher
# If not, install Java 17+ from https://adoptium.net/
```

### Port Already in Use

If port 8080 is already in use:

1. Change the port in `application.yml`:
```yaml
server:
  port: 8081
```

2. Or kill the process using port 8080:
```bash
# On Linux/macOS
lsof -ti:8080 | xargs kill -9

# On Windows
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

### Build Failures

If you encounter build failures:

```bash
# Clean and rebuild
./gradlew clean build

# If issues persist, clear Gradle cache
rm -rf ~/.gradle/caches
./gradlew clean build
```

### Thymeleaf Template Not Found

If you see "Template not found" errors:

- Ensure templates are in `src/main/resources/templates/`
- Check that file extensions are `.html`
- Verify controller return values match template paths

### Static Resources Not Loading

If CSS/JS files are not loading:

- Ensure files are in `src/main/resources/static/`
- Check browser console for 404 errors
- Verify paths in templates use Thymeleaf syntax: `th:href="@{/css/styles.css}"`

## Gradle Commands Reference

| Command | Description |
|---------|-------------|
| `./gradlew bootRun` | Start development server |
| `./gradlew build` | Build the project |
| `./gradlew clean` | Clean build artifacts |
| `./gradlew test` | Run tests |
| `./gradlew bootJar` | Build executable JAR file |

## Dependencies

### Core Dependencies
- **spring-boot-starter-web** - Spring MVC and embedded Tomcat
- **spring-boot-starter-thymeleaf** - Thymeleaf template engine
- **spring-boot-devtools** - Development tools (auto-reload)

### Build Dependencies
- **Gradle 8.5+** - Build tool
- **Java 17+** - Runtime

## Comparison with Vanilla JS MPA

| Feature | Vanilla JS MPA | Spring Boot MVC |
|---------|----------------|-----------------|
| **Build Tool** | Vite | Gradle |
| **Server** | Vite Dev Server | Embedded Tomcat |
| **Routing** | File-based | Controller-based |
| **Templates** | Static HTML | Thymeleaf |
| **Port** | 5173/3000 | 8080 |
| **Environment Config** | .env | application.yml |
| **Rendering** | Client-side | Server-side |

## Browser Support

- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- ES2015+ support required

## License

This project is proprietary and confidential. Unauthorized copying of any files in this repository, via any medium, is strictly prohibited.

© 2025 STCLab. All rights reserved.

See the [LICENSE](../LICENSE) file for details.

