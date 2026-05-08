# Security Insights Specification
[<img src="https://img.shields.io/badge/slack-@openssf/security%20insights-green.svg?logo=slack">](https://openssf.slack.com/messages/security_insights/)

<img align="right" src="docs/assets/security-insights-logo.png" alt="Security Insights Logo" width="200">

Security Insights provides a mechanism for projects to report information about their security in a machine-processable way. It is formatted as a YAML file to make it easy to read and edit by humans.

The data tracked within this specification is intended to fill the gaps between simplified solutions such as `SECURITY.md` and comprehensive automated solutions such as SBOMs. In that gap lay elements that must be self-reported by projects to allow end-users to make informed security decisions.

## What is Security Insights?

Security Insights is a standardized YAML format that enables open source projects to self-report their security practices, policies, and processes. This information helps:

- **Project maintainers** communicate their security posture clearly
- **Security researchers** understand how to report vulnerabilities
- **End users and organizations** evaluate the security of dependencies
- **Automated tools** parse and analyze security information consistently

## Quick Start

### For Project Maintainers

The [Get Started guide](https://security-insights.openssf.org/get-started.html) walks you through producing a valid `security-insights.yml`, including:

- whether to use a single-file layout or split across multiple repositories,
- copyable starting examples for each layout,
- the canonical `cue vet` command for validation, and
- where to publish the file so consuming tools can find it.

A single-repository project typically takes about 30 minutes from first read to a validated file.

### For Consumers

Look for `security-insights.yml` at the repository root or in the source-forge directory (`.github/`, `.gitlab/`, etc.). Treat the file as describing the project at the commit or release artifact it ships with.

For multi-repository projects, a child file's `header.project-si-source` field points at the raw URL of the parent file containing the `project:` section; consumers should fetch and merge that data.

## Documentation

- **[Get Started](https://security-insights.openssf.org/get-started.html)** - Step-by-step guide for producing a valid file
- **[Schema Documentation](docs/schema.md)** - Complete reference for all fields in the specification
- **[Examples](https://github.com/ossf/security-insights/tree/main/examples)** - Starting points for each layout:
  - [example-minimum.yml](https://github.com/ossf/security-insights/blob/main/examples/example-minimum.yml) - Single repository, minimal required fields
  - [example-full.yml](https://github.com/ossf/security-insights/blob/main/examples/example-full.yml) - Single repository, all possible fields
  - [example-multi-repository-project.yml](https://github.com/ossf/security-insights/blob/main/examples/example-multi-repository-project.yml) - Multi-repo: parent file holding the `project:` section
  - [example-multi-repository-project-reuse.yml](https://github.com/ossf/security-insights/blob/main/examples/example-multi-repository-project-reuse.yml) - Multi-repo: child file referencing the parent

## Releases

The Git repository typically remains unchanged from the latest release, but may diverge as incremental development takes place in preparation for an upcoming release. Any differences between the latest release and the main branch should be considered as non-authoritative previews of the next release.

You may download the official schema in the [latest release](https://github.com/ossf/security-insights/releases/latest).

## Tooling Ecosystem

As the adoption of Security Insights grows, so does the opportunity to automatically ingest it:

- **[si-tooling](https://github.com/ossf/si-tooling)** - Community-maintained tools for reading, validating and manipulating Security Insights data
- **[CLOMonitor](https://clomonitor.io/)** - The Linux Foundation's tool that parses Security Insights files to determine whether projects have reported on select security factors
- **[LFX Insights](https://insights.lfx.linuxfoundation.org/)** - The Linux Foundation's tool that reads a project's Security Insights file to evaluate security hygiene against the OSPS Baseline assessment requirements
- **[OSPS Baseline Scanner](https://github.com/marketplace/actions/open-source-project-security-baseline-scanner)** - GitHub Action that runs OSPS Baseline assessments on individual repositories using the same scanner as LFX Insights

## Contributing

The specification is maintained by the [Security Insights maintainers](https://github.com/ossf/security-insights/blob/main/docs/MAINTAINERS.md) according to the [governance documentation](https://github.com/ossf/security-insights/blob/main/docs/GOVERNANCE.md).

Discussion and feedback should take place in [GitHub Issues](https://github.com/ossf/security-insights/issues). We ask that you follow the [Security Insights Enhancement Proposal](https://github.com/ossf/security-insights/blob/main/docs/GOVERNANCE.md#security-insights-enhancement-proposals) process to explore potential changes to the specification.

## Get Involved

- **Slack**: Join the [OpenSSF Security Insights channel](https://openssf.slack.com/messages/security_insights/)
- **GitHub**: Contribute at [ossf/security-insights](https://github.com/ossf/security-insights)

