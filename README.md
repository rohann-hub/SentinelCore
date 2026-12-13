<div align="center">

<img src="./assets/cor.png" alt="SentinelCore Logo" width="110" style="margin-bottom: 15px;" />

# SentinelCore

**Lightweight, modular, and multi-language system utilities.**

<p align="center">
  <img src="https://img.shields.io/badge/Go-FFFFFF?style=flat&logo=go&logoColor=00ADD8" alt="Go" />
  <img src="https://img.shields.io/badge/Rust-FFFFFF?style=flat&logo=rust&logoColor=FF4500" alt="Rust" />
  <img src="https://img.shields.io/badge/JavaScript-FFFFFF?style=flat&logo=javascript&logoColor=F7DF1E" alt="JavaScript" />
</p>

![Status](https://img.shields.io/badge/Status-In%20Development-orange)
![GitHub stars](https://img.shields.io/github/stars/rohann-hub/SentinelCore)
![GitHub forks](https://img.shields.io/github/forks/rohann-hub/SentinelCore)
![Last Commit](https://img.shields.io/github/last-commit/rohann-hub/SentinelCore)
![GitHub Issues](https://img.shields.io/github/issues/rohann-hub/SentinelCore)

</div>

---

## Overview

SentinelCore is a multi-language collection of modular utilities
designed for backend development, system monitoring, security,
concurrency, and reliable application development.

The project explores practical implementations using Go, Rust,
and JavaScript, with a focus on simplicity, performance,
modularity, and reusable code.

## Features

- Structured logging and log parsing
- HTTP health check endpoints
- Input validation and sensitive data redaction
- Concurrent worker pools
- Rate limiting
- SHA-256 hashing and checksums
- Atomic metrics collection
- In-memory caching
- Retry mechanisms
- Bounded event buffering
- Environment configuration

## Tech Stack

| Language | Purpose |
|----------|---------|
| Go | Backend utilities, concurrency, and system services |
| Rust | Performance-oriented utilities and memory-safe operations |
| JavaScript | Asynchronous operations and backend utilities |

## Project Structure

The following structure includes modules introduced through
the project's pull requests.

```text
SentinelCore/
├── examples/
│   ├── go/
│   │   ├── logger.go
│   │   ├── health.go
│   │   ├── validator.go
│   │   ├── worker.go
│   │   └── config.go
│   │
│   └── rust/
│       ├── checksum.rs
│       ├── parser.rs
│       ├── metrics.rs
│       ├── cache.rs
│       └── retry.rs
│
├── javascript/
│   ├── rateLimiter.js
│   ├── hash.js
│   ├── sanitize.js
│   ├── retry.js
│   └── eventBuffer.js
│
└── README.md
