# Relicta Demo Repository

This repository demonstrates [Relicta](https://github.com/relicta-tech/relicta) - AI-powered release management for modern software teams.

## About This Demo

This is a sample Go CLI application used in Relicta video tutorials and documentation. It showcases:

- 🚀 **Automated versioning** with semantic version calculation
- 📝 **AI-generated release notes** from conventional commits
- 🔌 **GitHub plugin integration** for creating releases
- 📊 **Release governance** with CGP (Change Governance Protocol)

## Video Tutorials

1. **Basic Release Workflow** - Getting started with `relicta plan`, `bump`, `notes`, `approve`, `publish`
2. **GitHub Plugin Setup** - Configuring the GitHub plugin for automated releases
3. **Multi-Platform Publishing** - Publishing to npm, PyPI, Docker Hub simultaneously
4. **AI-Powered Release Notes** - Using OpenAI/Anthropic for intelligent changelogs
5. **Custom Plugin Development** - Building plugins with the SDK

## Quick Start

```bash
# Install relicta
brew install relicta-tech/tap/relicta

# Clone this demo
git clone https://github.com/relicta-tech/relicta-demo.git
cd relicta-demo

# Initialize relicta config
relicta init

# Plan a release
relicta plan

# Generate release notes
relicta notes

# Approve and publish
relicta approve
relicta publish
```

## Demo Project Structure

```
relicta-demo/
├── cmd/demo/          # CLI entry point
├── internal/          # Application logic
├── relicta.config.yaml # Relicta configuration
├── go.mod             # Go module definition
└── Makefile           # Build automation
```

## Sample Commits

This repo uses [Conventional Commits](https://www.conventionalcommits.org/):

- `feat: add user greeting command` → minor version bump
- `fix: correct timezone handling` → patch version bump
- `feat!: redesign API structure` → major version bump
- `docs: update installation guide` → no version bump
- `chore: update dependencies` → no version bump

## Configuration

See `relicta.config.yaml` for the release configuration including:

- Versioning strategy (conventional commits)
- Changelog generation settings
- Plugin configurations (GitHub)

## License

MIT License - see [LICENSE](LICENSE)

---

**Part of the [Relicta](https://github.com/relicta-tech/relicta) ecosystem**
