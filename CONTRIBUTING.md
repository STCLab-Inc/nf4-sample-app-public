# Contributing to NetFUNNEL Sample Applications

Thank you for your interest in contributing to the NetFUNNEL Sample Applications! This document provides guidelines for contributing to this project.

## Code of Conduct

This project adheres to a code of conduct. By participating, you are expected to uphold this code. Please report unacceptable behavior to the project maintainers.

## How to Contribute

### Reporting Issues

Before creating an issue, please:

1. Check if the issue already exists
2. Use the appropriate issue template
3. Provide clear steps to reproduce the issue
4. Include relevant system information (OS, browser, etc.)

### Suggesting Enhancements

We welcome suggestions for improvements! Please:

1. Use the enhancement issue template
2. Clearly describe the proposed enhancement
3. Explain why this enhancement would be useful
4. Provide examples if applicable

### Pull Request Process

1. **Fork the repository** and create your branch from `main`
2. **Create a feature branch** with a descriptive name (e.g., `feature/add-new-sample`, `fix/navigation-bug`)
3. **Make your changes** following the coding standards below
4. **Test your changes** thoroughly
5. **Update documentation** if necessary
6. **Submit a pull request** with a clear description

### Branch Naming Convention

- `feature/` - New features
- `fix/` - Bug fixes
- `docs/` - Documentation updates
- `refactor/` - Code refactoring
- `test/` - Adding or updating tests

### Commit Message Format

Use clear, descriptive commit messages:

```
type(scope): brief description

Detailed explanation if necessary
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

Examples:
- `feat(android): add new navigation pattern`
- `feat(ios): add new SwiftUI component`
- `fix(web): resolve routing issue in section2`
- `docs: update README with new setup instructions`

## Coding Standards

### Android Development

- Follow [Kotlin Coding Conventions](https://kotlinlang.org/docs/coding-conventions.html)
- Use meaningful variable and function names
- Add comments for complex logic
- Follow MVVM architecture pattern
- Use ViewBinding for UI components
- Implement proper error handling

### iOS Development

- Follow [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/)
- Use meaningful variable and function names
- Add comments for complex logic
- Follow MVVM architecture pattern with ObservableObject and @StateObject
- Use SwiftUI NavigationStack for single view architecture
- Implement proper error handling with Result types
- Use Swift Concurrency for asynchronous operations
- Follow iOS Human Interface Guidelines
- Use Xcode 15.0+ and target iOS 17.0+

### Web Development

- Follow [JavaScript Standard Style](https://standardjs.com/)
- Use meaningful variable and function names
- Add JSDoc comments for functions
- Use ES6+ features appropriately
- Implement proper error handling
- Ensure cross-browser compatibility

### General Guidelines

- Write clean, readable code
- Add appropriate comments
- Follow existing code style
- Test your changes
- Update documentation when needed

## Testing

### Android Testing

- Write unit tests for business logic
- Test UI components when applicable
- Ensure all tests pass before submitting PR

### iOS Testing

- Write unit tests for business logic
- Test SwiftUI components when applicable
- Use XCTest framework for testing
- Test on iOS 17.0+ devices and simulators
- Ensure all tests pass before submitting PR

### Web Testing

- Test in multiple browsers
- Verify responsive design
- Test JavaScript functionality
- Ensure accessibility standards

## Documentation

- Update README files when adding new features
- Add inline comments for complex code
- Update API documentation if applicable
- Include examples in documentation

## Review Process

1. All pull requests require review from maintainers
2. Address feedback promptly
3. Make requested changes
4. Ensure all checks pass
5. Wait for approval before merging

## Getting Help

If you need help:

1. Check existing issues and discussions
2. Create a new issue with the "question" label
3. Contact the project maintainers

## License

By contributing to this project, you agree that your contributions will be licensed under the same license as the project.

## Thank You

Thank you for contributing to NetFUNNEL Sample Applications! Your contributions help make this project better for everyone.
