# Security Policy

## Supported Versions

We provide security updates for the following versions of NetFUNNEL Sample Applications:

| Version | Supported          |
| ------- | ------------------ |
| 1.0.x   | :white_check_mark: |
| < 1.0   | :x:                |

## Reporting a Vulnerability

We take security vulnerabilities seriously. If you discover a security vulnerability, please follow these steps:

### How to Report

1. **DO NOT** create a public GitHub issue for security vulnerabilities
2. Create a private security advisory on GitHub
3. Include the following information:
   - Description of the vulnerability
   - Steps to reproduce the issue
   - Potential impact
   - Any suggested fixes (if you have them)

### What to Expect

- We will acknowledge receipt of your report within 48 hours
- We will provide regular updates on our progress
- We will work with you to understand and resolve the issue quickly
- We will credit you for the discovery (unless you prefer to remain anonymous)

### Response Timeline

- **Initial Response**: Within 48 hours
- **Status Update**: Within 1 week
- **Resolution**: Depends on complexity, but we aim for quick resolution

## Security Best Practices

### For Contributors

When contributing to this project, please follow these security guidelines:

1. **Never commit sensitive information**:
   - API keys
   - Passwords
   - Personal data
   - Database credentials

2. **Use secure coding practices**:
   - Validate all inputs
   - Sanitize user data
   - Use parameterized queries
   - Implement proper error handling

3. **Keep dependencies updated**:
   - Regularly update dependencies
   - Monitor for security advisories
   - Use tools like `npm audit` or `gradle dependencies`

### For Users

When using these sample applications:

1. **Never use in production** without proper security review
2. **Update dependencies** regularly
3. **Implement proper authentication** and authorization
4. **Use HTTPS** in production environments
5. **Regular security audits** of your implementation

## Known Security Considerations

### Android Sample

- The sample uses placeholder API endpoints - replace with secure endpoints
- Implement proper certificate pinning for production use
- Add proper input validation for all user inputs
- Implement secure storage for sensitive data

### iOS Sample

- The sample uses placeholder API endpoints - replace with secure endpoints
- Implement proper certificate pinning for production use
- Add proper input validation for all user inputs
- Use Keychain for secure storage of sensitive data
- Implement proper App Transport Security (ATS) settings
- Ensure iOS 17.0+ compatibility for security features
- Use Swift Concurrency safely for asynchronous operations

### Web Sample

- The sample uses HTTP - use HTTPS in production
- Implement proper CORS policies
- Add input validation and sanitization
- Implement proper session management

## Security Updates

Security updates will be released as soon as possible after discovery and resolution. We will:

1. Create a security advisory
2. Release a patched version
3. Update documentation if necessary
4. Notify users through appropriate channels

## Contact

For security-related questions or concerns, please create a GitHub issue with the "security" label.

## Acknowledgments

We appreciate the security research community and welcome responsible disclosure of vulnerabilities. Thank you for helping keep our project secure!
