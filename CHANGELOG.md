# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- added the numbered stages (`10-code-check`, `20-security`, `30-tests`, `40-delivery`) exposed as includable makefiles (`common.mk`, `golang.mk`, `javascript.mk`), stage scripts and reusable GitHub Actions workflows (`golang-ci`, `node-ci`, `docker-delivery`) — a new repo gains the full pipeline for the cost of a few `uses:` lines, and local `make` runs exactly the same scripts as CI.
- added the central Go lint config (`configs/golangci.yml`, golangci-lint v2, curated linters enforcing the house rules: no stdlib `log`, no globals/inits, external test packages, comments ending with a period, wrapped boundary errors) — tool config lives here, projects only keep justified false-positive suppressions.
- pinned every third-party action to a commit SHA and every tool to an explicit version (golangci-lint 2.13.1, gitleaks v8.30.1) because a mutable tag can be repointed.
- installed golangci-lint from the official release archive, checksum-verified, instead of `go install`: the bundled goimports/gofumpt format through the `go/printer` of the standard library belonging to the Go version that **compiled** the tool, so a source build ties formatting to whichever Go the runner (or the developer's machine) happens to have. The same version number then formats differently in different places and the local gate lies — observed as two builds of 2.13.1, one with go1.26.6 and one with go1.27.0, reversing each other's indentation on the same file.
- made test jobs independent from security jobs in both CI workflows because tests are the primary signal — a broken scanner must never silently skip the suite.
