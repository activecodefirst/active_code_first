# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2024-12-17

### Added
- Initial release of ActiveCodeFirst core gem
- Model definition DSL with attribute support
- Type system (String, Integer, Boolean, Time)
- Type registry for custom types
- Adapter interface and registry
- Index definition support (single and composite)
- Validation framework
- Migration framework
- Configuration system
- Rake tasks for migrations
- Comprehensive test suite (RSpec + Cucumber)
- Documentation and examples

### Features
- Define models with explicit schema in code
- Support for multiple ORMs through adapter pattern
- Built-in type validation
- Index management (attribute and composite indices)
- Validations (presence, numericality, length, format)
- Migration DSL for schema changes
- Serialization support (to_h, as_json)

[Unreleased]: https://github.com/yourusername/active_code_first/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/yourusername/active_code_first/releases/tag/v0.1.0
