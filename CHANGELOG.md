# Development Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2025-12-06

### Added
- Initial project setup with modular architecture
- Producer module for generating synthetic patterns
- ML Consumer module for real-time classification
- Streamlit dashboard for visualization
- Docker Compose infrastructure
- Configuration management system
- Comprehensive documentation and examples
- GitHub-ready project structure

### Changed
- Restructured codebase from flat to modular architecture
- Updated all imports to use new module structure
- Improved error handling and logging

### Fixed
- Streamlit deprecation issues (st.experimental_rerun → st.rerun)
- Python environment conflicts
- Kafka connection error handling

---

## Versioning

This project uses Semantic Versioning:
- MAJOR version for incompatible API changes
- MINOR version for added functionality in a backwards compatible manner
- PATCH version for backwards compatible bug fixes

---

## Release Process

1. Update version in `setup.py` and `src/config.py`
2. Update CHANGELOG.md
3. Create git tag: `git tag v0.1.0`
4. Push to GitHub: `git push origin v0.1.0`
5. Create release on GitHub
