# Contributing to ML Realtime Pattern Recognition

Thank you for your interest in contributing to this project! Here are the guidelines we follow.

## Code of Conduct

- Be respectful and inclusive
- Welcome newcomers
- Focus on constructive feedback
- Report inappropriate behavior to project maintainers

## Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/yourusername/ml_realtime_patternrec_kafka.git
   cd ml_realtime_patternrec_kafka
   ```
3. **Create a feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Development Setup

1. Create a virtual environment:
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

2. Install development dependencies:
   ```bash
   pip install -r requirements.txt
   pip install pytest black pylint
   ```

3. Make your changes and test locally

## Code Standards

### Style Guide

We follow [PEP 8](https://www.python.org/dev/peps/pep-0008/) conventions:

- Use `black` for code formatting:
  ```bash
  black src/
  ```

- Use `pylint` for linting:
  ```bash
  pylint src/
  ```

### Documentation

- Add docstrings to all functions and classes:
  ```python
  def my_function(param1, param2):
      """
      Brief description.
      
      Args:
          param1: Description
          param2: Description
          
      Returns:
          Description of return value
      """
  ```

- Update README.md if adding new features
- Add comments for complex logic

## Testing

- Write tests for new features in `tests/`
- Run tests before submitting PR:
  ```bash
  pytest tests/
  ```

## Submitting Changes

1. **Commit your changes**:
   ```bash
   git commit -m "feat: add amazing feature"
   ```
   
   Follow [Conventional Commits](https://www.conventionalcommits.org/):
   - `feat:` - New feature
   - `fix:` - Bug fix
   - `docs:` - Documentation
   - `style:` - Code style
   - `test:` - Tests

2. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

3. **Create a Pull Request** on GitHub with:
   - Clear title and description
   - Link to related issues
   - Screenshots (if UI changes)
   - Testing details

## Pull Request Checklist

- [ ] Code follows style guidelines
- [ ] All tests pass
- [ ] Documentation updated
- [ ] No breaking changes (or justified)
- [ ] Commits are meaningful
- [ ] No merge conflicts

## Reporting Bugs

When reporting bugs, include:
- Python version (`python --version`)
- OS and environment
- Step-by-step reproduction
- Expected vs actual behavior
- Error messages/logs
- Your environment configuration

## Feature Requests

Describe:
- Use case and motivation
- Expected behavior
- Examples of similar features
- Potential implementation approach

## Questions?

- 📖 Check existing documentation
- 🔍 Search closed issues
- 💬 Open a discussion
- 📧 Contact maintainers

## Recognition

Contributors will be:
- Added to CONTRIBUTORS.md
- Thanked in release notes
- Featured in project documentation

Thank you for making this project better! 🎉
