# Contributing Guide

Thank you for considering contributing to this project! This guide will help you get started.

## Getting Started

1. **Fork the repository**
2. **Clone your fork**
   ```bash
   git clone https://github.com/your-username/myapp.git
   cd myapp
   ```
3. **Install dependencies**
   ```bash
   flutter pub get
   ```
4. **Create a branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Development Workflow

### 1. Code Style

Follow the [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style):

- Use `flutter format` before committing
- Follow naming conventions:
  - Classes: `PascalCase`
  - Variables/functions: `camelCase`
  - Constants: `SCREAMING_SNAKE_CASE`
  - Private members: `_leadingUnderscore`

### 2. Linting

Run the analyzer before committing:

```bash
flutter analyze
```

Fix any issues reported.

### 3. Testing

Write tests for new features:

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

Maintain test coverage above 70%.

### 4. Documentation

- Document all public APIs
- Update README if adding new features
- Add inline comments for complex logic
- Update relevant documentation in `/docs`

## Commit Guidelines

### Commit Message Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- **feat**: New feature
- **fix**: Bug fix
- **docs**: Documentation changes
- **style**: Code style changes (formatting, etc.)
- **refactor**: Code refactoring
- **test**: Adding or updating tests
- **chore**: Maintenance tasks

### Examples

```bash
feat(auth): add email verification

Implement email verification flow with OTP codes.
Includes UI screens and API integration.

Closes #123
```

```bash
fix(jobs): correct pagination offset calculation

The pagination was skipping items due to incorrect
offset calculation in the repository layer.

Fixes #456
```

## Pull Request Process

### 1. Before Submitting

- [ ] Code follows style guidelines
- [ ] All tests pass
- [ ] New tests added for new features
- [ ] Documentation updated
- [ ] No merge conflicts
- [ ] Commits are clean and descriptive

### 2. PR Description Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
Describe testing performed

## Screenshots (if applicable)
Add screenshots for UI changes

## Checklist
- [ ] Code follows style guidelines
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] No breaking changes (or documented)
```

### 3. Review Process

- PRs require at least one approval
- Address all review comments
- Keep PRs focused and small
- Rebase on main before merging

## Code Review Guidelines

### As a Reviewer

- Be respectful and constructive
- Focus on code quality and maintainability
- Check for test coverage
- Verify documentation is updated
- Test the changes locally if needed

### As an Author

- Respond to all comments
- Don't take feedback personally
- Ask questions if unclear
- Make requested changes promptly

## Project Structure

```
lib/
├── config/         # Configuration files
├── models/         # Data models
├── providers/      # State management
├── repositories/   # Data layer
├── screens/        # UI screens
├── services/       # Business logic
├── widgets/        # Reusable widgets
└── utils/          # Utilities
```

## Adding New Features

### 1. Plan

- Discuss in an issue first
- Get feedback on approach
- Break into smaller tasks

### 2. Implement

- Follow existing patterns
- Keep changes focused
- Write tests alongside code

### 3. Document

- Add inline documentation
- Update relevant guides
- Include usage examples

## Reporting Bugs

### Bug Report Template

```markdown
## Description
Clear description of the bug

## Steps to Reproduce
1. Go to '...'
2. Click on '...'
3. See error

## Expected Behavior
What should happen

## Actual Behavior
What actually happens

## Environment
- Flutter version:
- Dart version:
- OS:
- Device:

## Screenshots
If applicable

## Additional Context
Any other relevant information
```

## Feature Requests

### Feature Request Template

```markdown
## Feature Description
Clear description of the feature

## Use Case
Why is this feature needed?

## Proposed Solution
How should it work?

## Alternatives Considered
Other approaches considered

## Additional Context
Any other relevant information
```

## Development Setup

### Required Tools

- Flutter SDK 3.9.2+
- Dart SDK 3.9.2+
- IDE (VS Code or Android Studio)
- Git

### Recommended VS Code Extensions

- Dart
- Flutter
- GitLens
- Error Lens
- Better Comments

### Environment Setup

1. Copy `.env.example` to `.env`
2. Configure API endpoints
3. Run `flutter pub get`
4. Run `flutter run`

## Performance Guidelines

- Use `const` constructors where possible
- Avoid rebuilding widgets unnecessarily
- Implement proper caching
- Profile before optimizing
- Use `ListView.builder` for long lists

## Security Guidelines

- Never commit secrets or API keys
- Use environment variables
- Validate all user inputs
- Sanitize data before display
- Use secure storage for sensitive data

## Questions?

- Open an issue for questions
- Check existing issues first
- Be specific and provide context

## License

By contributing, you agree that your contributions will be licensed under the same license as the project.

## Recognition

Contributors will be recognized in the project README.

Thank you for contributing! 🎉
