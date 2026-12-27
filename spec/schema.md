# Security Insights _(v2.2.0)_

**Table of Contents**

* 
{:toc}

---

## #SecurityInsights

SecurityInsights defines a schema that projects can use to report information about their security in a machine-processable way. The data tracked within this specification is intended to fill the gaps between simplified solutions such as SECURITY.md and comprehensive automated solutions such as SBOMs. In that gap lay elements that must be self-reported by projects to allow end-users to make informed security decisions.

`header` **[Header](#header)** _Required_

header captures high level metadata about the schema.

`project` **[Project](#project)**

project describes the overall project, including basic info, documentation links, repositories, vulnerability reporting, and security details. Required for single-repository files and for the parent file in a multi-repository project. Omit this field in child files; they inherit it via `header.project-si-source`.

`repository` **[Repository](#repository)**

repository describes repository-related configurations, including status, policies, team members, documentation, license, releases, and security posture. Required for single-repository files and for child files in a multi-repository project (i.e. files that set `header.project-si-source`). Optional in a parent file when project-level information is the only thing the parent contributes.

## #Assessment

Assessment represents the results of a security assessment, including comments, evidence, and date.

`comment` **string** _Required_

Notes or commentary about the findings or purpose of the assessment.

`date` **[Date](#date)**

The date the assessment was published.

`evidence` **[URL](#url)**

The URL where the assessment report or artifact is located.

`name` **string**

The name or identifier of the assessment artifact.

## #Attestation

Attestation describes an [in-toto attestation](https://github.com/in-toto/attestation/blob/main/spec/README.md#in-toto-attestation-framework-spec), including its name, location, predicate URI, and any additional comments.

`location` **[URL](#url)** _Required_

A web location where the attestation can be found.

`name` **string** _Required_

The name or identifier of the attestation.

`predicate-uri` **string** _Required_

A URI identifying the attestation’s predicate type. Example: `https://slsa.dev/provenance/v1`

`comment` **string**

Additional context or instructions for using the attestation.

## #Contact

Contact represents a person or entity responsible for the project, including their name, affiliation, and contact details.

`name` **string** _Required_

The contact person's name.

`primary` **boolean** _Required_

Indicates whether this is the first point of contact for inquiries. Only one entry should be marked as primary.

`affiliation` **string**

The entity with which the contact is affiliated, such as a school or employer.

`email` **[Email](#email)**

A preferred email address to reach the contact.

`social` **string**

A social media handle or profile for the contact.

## #DocumentReference

DocumentReference points to a machine-readable document published outside this file, such as a release lifecycle document or a security advisory feed, and names its format. The linked document is authoritative; where it disagrees with this entry, the document prevails.

`location` **[URL](#url)** _Required_

A web location where the document can be found.

`predicate-uri` **string** _Required_

A URI identifying the document format, such as the versioned schema URI of the format. Example: `https://tc54.org/schemas/cle/cle-1.0.0.schema.json`

`comment` **string**

Additional context about the document.

`purl` **[PackageURL](#packageurl)**

The Package URL (PURL, ECMA-427) of the component the document covers, without a version. Recommended when the document covers a single component and more than one component is released; omit it when the document identifies its components itself. To comply with purl, write any `@` in a name as `%40`, as in `pkg:npm/%40scope/name`.

## #Header

The Header object captures high-level metadata about the schema.

`last-reviewed` **[Date](#date)** _Required_

The date when the document or data was last reviewed.

`last-updated` **[Date](#date)** _Required_

The date when the document or data was last updated.

`schema-version` **[SchemaVersion](#schemaversion)** _Required_

The version of the Security Insights schema being used.

`url` **[URL](#url)** _Required_

The canonical URL where this file is published (e.g., a raw file URL in a version control system). It lets readers find the latest version of the file when they hold an outdated copy, such as one from a past release artifact. This is not the project URL — list project URLs in `project.repositories` instead.

`comment` **string**

Additional information about the schema.

`project-si-source` **[URL](#url)**

The URL of a parent Security Insights file whose project information this file inherits. Use this when many repositories share one project's data. The URL must be publicly readable and return raw YAML (content-type "text/plain" or "application/yaml"), not an HTML page.

## #License

License identifies a license by its SPDX expression and a link to its text.

`expression` **string** _Required_

The license in [SPDX expression](https://spdx.org/licenses/) format. Example: `Apache-2.0`

`url` **[URL](#url)** _Required_

A web address where the license can be found.

## #Link

Link is a URI paired with a comment explaining what it points to.

`comment` **string** _Required_

Instructions or information about the link.

`uri` **string** _Required_

A link to a resource, not restricted to http/s.

## #Project

Project describes the overall project, including basic info, documentation links, repositories, vulnerability reporting, and security details.

`administrators` **array[[Contact](#contact)]** _Required_

A list of 1 or more individuals who have administrative access to the project's resources.

`name` **string** _Required_

The name of the project.

`repositories` **array[[ProjectRepository](#projectrepository)]** _Required_

A list of 1 or more repositories that are part of this project, including the repository this file is published in.

`vulnerability-reporting` **[VulnerabilityReporting](#vulnerabilityreporting)** _Required_

An object describing how security vulnerabilities can be reported and how they are handled by the project.

`documentation` **[ProjectDocumentation](#projectdocumentation)**

the project's documentation resources

`funding` **[URL](#url)**

A URL to information about sponsorships, donations, or other funding topics.

`homepage` **[URL](#url)**

A path to the project’s landing page. This may be a project website, a version control system repository, or a project/organization page in the VCS.

`roadmap` **[URL](#url)**

A URL pointing to a roadmap or schedule for planned features and releases.

`steward` **[Steward](#steward)**

An organization that provides sustained support for the development of this project as free and open-source software — a "steward" as defined by the [European Union Cyber Resilience Act, Article 3](https://eur-lex.europa.eu/eli/reg/2024/2847/oj/eng#art_3).

## #ProjectDocumentation

ProjectDocumentation contains links to various documents related to the project, including design documents, detailed guides, code of conduct, AI contribution policy, quickstart guides, release processes, support policies, and signature verification.

`ai-contribution-policy` **[URL](#url)**

URL to the project's policy on the use of AI in contributions.

`code-of-conduct` **[URL](#url)**

URL to the document outlining contributor and user conduct guidelines.

`design` **[URL](#url)**

URL to design documentation for this project.

`detailed-guide` **[URL](#url)**

URL to more extensive or advanced documentation.

`quickstart-guide` **[URL](#url)**

URL to a concise guide to basic functionality for new users.

`release-process` **[URL](#url)**

URL describing how releases are planned, prepared, and published.

`signature-verification` **[URL](#url)**

URL to documentation explaining how to verify digital signatures on assets.

`support-policy` **[URL](#url)**

URL to documentation describing how releases are supported. See [Recommendations for publishing End-of-life dates and support timelines](https://endoflife.date/recommendations) for best practices.

## #ProjectRepository

The ProjectRepository object describes a repository that is part of a project, including its name, comment, and URL.

`comment` **string** _Required_

Explanation of the repository purpose or contents and its relation to the rest of the project.

`name` **string** _Required_

The name or short label of the repository.

`url` **[URL](#url)** _Required_

The URL where the repository is hosted.

## #ReleaseAttestation

ReleaseAttestation is an `Attestation` produced for each release. It has the same fields, plus `purl`, and its `location` may include the placeholder `{version}`, as described on `ReleaseDetails`.

`location` **[URL](#url)** _Required_

A web location where the attestation can be found. It may include the placeholder `{version}`, as described on `ReleaseDetails`.

`name` **string** _Required_

The name or identifier of the attestation.

`predicate-uri` **string** _Required_

A URI identifying the attestation’s predicate type. Example: `https://slsa.dev/provenance/v1`

`comment` **string**

Additional context or instructions for using the attestation.

`purl` **[PackageURL](#packageurl)**

The Package URL (PURL, ECMA-427) of the component the attestation covers, without a version. A consumer needs it to fill in `{version}` in `location`: it says which component's release version to use, in the form described on `ReleaseDetails`. The attestation names its artifacts in its `subject`, but a consumer cannot read that until it has fetched the attestation. Recommended when more than one component is released. To comply with purl, write any `@` in a name as `%40`, as in `pkg:npm/%40scope/name`.

## #ReleaseDetails

ReleaseDetails describes the release process for the repository, including automated pipelines, distribution points, changelogs, licenses, and attestations. The URLs in `changelog`, `license.url` and `attestations[].location`, and in `repository.security.tools[].results.release.location`, may include the placeholder `{version}`. A consumer replaces it with the version of the release it is looking for. Where the entry has a `purl`, that is the version of the component it names, exactly as it appears in the component's Package URL (PURL), such as `1.2.3` for `pkg:npm/foobar@1.2.3` or `v1.2.3` for a Go module. Where the PURL version is a digest, as for `oci`, it is the release version as the project publishes it. Otherwise, as in `changelog` and `license.url`, it is the release version as the project publishes it. The project chooses that form and writes the URL to fit it, such as `v{version}` where the version is `1.2.3`. A repository that releases more than one component should set `purl` on each entry that covers a single component, and should use the placeholder in `changelog` and `license.url` only when its components share one version. `{` and `}` are not valid in a URL (RFC 3986), so in these fields `{version}` is always the placeholder. No other placeholders are defined, and no other field takes one.

`automated-pipeline` **boolean** _Required_

Indicates if the repository uses an automated release pipeline.

`distribution-points` **array[[Link](#link)]** _Required_

A list of 1 or more links describing where the repository’s releases are distributed. This may be the VCS releases page, a package manager, or other distribution points.

`attestations` **array[[ReleaseAttestation](#releaseattestation)]**

List of attestations for the repository’s releases. Each `location` may include the placeholder `{version}`.

`changelog` **[URL](#url)**

A URL to the repository’s release changelog. It may include the placeholder `{version}`.

`license` **[License](#license)**

Describes the license details specifically for releases. This should be used when the release license differs from the repository license. Its `url` may include the placeholder `{version}`.

`lifecycle` **array[[DocumentReference](#documentreference)]**

Machine-readable documents stating lifecycle milestones for the releases of this repository's components, such as end of support, end of security support and end of life, one entry per document. For example, a Common Lifecycle Enumeration (CLE, ECMA-428) document. Complements the prose `project.documentation.support-policy`. Set `purl` on each entry that covers a single component when the repository releases more than one component. This records the project's own published lifecycle; it is not by itself a Cyber Resilience Act support period, which is declared by a manufacturer.

## #Repository

The Repository object specifies repository-related configurations, including status, policies, team members, documentation, license, releases, and security posture.

`accepts-automated-change-request` **boolean** _Required_

Indicates whether the repository accepts automated or machine-generated change requests.

`accepts-change-request` **boolean** _Required_

Indicates whether the repository currently accepts any change requests.

`core-team` **array[[Contact](#contact)]** _Required_

A list of 1 or more core team members for this repository, such as maintainers or approvers.

`license` **[License](#license)** _Required_

The license information for this repository.

`security` **[SecurityPosture](#securityposture)** _Required_

An object describing security-related artifacts, champions, and tooling for the repository.

`status` **string** _Required_

Indicates the repository’s current [Repo Status](https://repostatus.org): the development status of this repository's codebase. For artifacts released by this repository, use `release.lifecycle` instead.

Allowed values: `active`, `abandoned`, `concept`, `inactive`, `moved`, `suspended`, `unsupported`, `WIP`.

`url` **[URL](#url)** _Required_

The main URL for this repository.

`bug-fixes-only` **boolean**

Specifies whether the repository only accepts bug-fixes and not feature work.

`documentation` **[RepositoryDocumentation](#repositorydocumentation)**

Documentation links for the repository, including links to contributing guides, dependency management policies, governance documents, and review policies.

`no-third-party-packages` **boolean**

Indicates whether the repository universally avoids package dependencies from outside of the project.

`release` **[ReleaseDetails](#releasedetails)**

Release describes the release process for the repository.

## #RepositoryDocumentation

RepositoryDocumentation contains links to various documents related to the repository, including contributing guides, dependency management policies, governance documents, and review policies.

`contributing-guide` **[URL](#url)**

URL to a document outlining the process for contributing to the repository.

`dependency-management-policy` **[URL](#url)**

URL to a document outlining the process for managing dependencies in the repository.

`governance` **[URL](#url)**

URL to any governance documents regarding roles, responsibilities, processes, and decision-making.

`review-policy` **[URL](#url)**

URL to a document outlining the process for reviewing changes to the repository.

`security-policy` **[URL](#url)**

URL with information about the repository's security, including the policy for reporting security vulnerabilities.

## #SecurityPosture

SecurityPosture describes the security posture of the repository, including assessments, champions, and tools.

`assessments` **object** _Required_

An object describing security assessments for the repository.  Contains the following elements:

 * `self` **[Assessment](#assessment)** _Required_

   Results of the contributor team's assessment of software produced by this repository.

 * `third-party` **array[[Assessment](#assessment)]**

   Results of third-party assessments of software produced by this repository.

`champions` **array[[Contact](#contact)]**

A list of core team members who advocate for continuous improvement of security practices. These individuals may take responsibility for security reviews, training, interfacing with stakeholders on security topics, or other similar activities.

`tools` **array[[SecurityTool](#securitytool)]**

A list of objects describing security-related tools used in the repository.

## #SecurityTool

SecurityTool describes a security-related tool used in the repository, including its name, type, version, rulesets, integration details, and results.

`integration` **[SecurityToolIntegration](#securitytoolintegration)** _Required_

An object describing how the tool is integrated with the project.

`name` **string** _Required_

The name of the tool.

`results` **[SecurityToolResults](#securitytoolresults)** _Required_

Where to find the tool's scan results, grouped by how they are run (ad hoc, CI, or release).

`rulesets` **array[string]** _Required_

The set of rules or configurations applied by the tool. If customization is not enabled, the only value here should be "default".

`type` **string** _Required_

The general category or type of the tool.

Allowed values: `fuzzing`, `container`, `secret`, `SCA`, `SAST`, `other`.

`comment` **string**

Additional notes about the tool’s usage or configuration.

`version` **string**

The version of the tool that is used.

## #SecurityToolIntegration

SecurityToolIntegration describes how a security tool is integrated into the repository, including whether it is used in scheduled processes, continuous integration, or during the release process.

`adhoc` **boolean** _Required_

Indicates whether the tool is used in a scheduled process or supports on-demand execution.

`ci` **boolean** _Required_

Indicates whether the tool is used in the continuous integration process.

`release` **boolean** _Required_

Indicates whether the tool is run before or during the release process.

## #SecurityToolResults

SecurityToolResults describes the results of security scans, including those run on-demand, in continuous integration, and during the release process.

`adhoc` **[Attestation](#attestation)**

Results of scheduled or on-demand security scans.

`ci` **[Attestation](#attestation)**

Results of security scans run in the continuous integration process.

`release` **[ReleaseAttestation](#releaseattestation)**

Results of security scans run in the build and release process. Its `location` may include the placeholder `{version}`, as described on `ReleaseDetails`.

## #Steward

Steward describes an organization that provides sustained support for the development of this project. While useful for any context, this fits the definition provided by the Cyber Resilience Act, Article 3(14). Naming a steward here records which steward the project works with; it does not by itself assign responsibility to the named entity. The fields are provided by the author of this file for convenience and are not authoritative.

`comment` **string** _Required_

Information about the relationship between this project and its steward.

`uri` **string** _Required_

A link to the steward, such as its website.

`csirt` **[Link](#link)**

The Computer Security Incident Response Team (CSIRT) designated as coordinator that the steward reports to under Cyber Resilience Act Article 24(3). Link to the CSIRT's own page. Provided by the author of this file for convenience; not authoritative. Leave it out if the CSIRT is not known.

`cybersecurity-policy` **[URL](#url)**

URL of the steward's cybersecurity policy under Cyber Resilience Act Article 24(1). This is separate from `project.vulnerability-reporting.policy`, which says how to report a vulnerability to the project. Several projects may link to the same policy.

`declaration` **[URL](#url)**

URL of the steward's own published statement of the support it provides to this project, such as hosting infrastructure or contributing to development. The statement is the steward's to make; this field links to it.

`identifier` **[EntityIdentifier](#entityidentifier)**

A stable identifier for the steward's legal entity, written as `scheme:value`. Preferred: a Legal Entity Identifier (ISO 17442), written as `LEI:` followed by the 20-character code. Alternatives: an EU VAT number or a national business register ID.

`market-surveillance-authority` **[Link](#link)**

The market surveillance authority the steward cooperates with under Cyber Resilience Act Article 24(2). Link to the authority's own page. Provided by the author of this file for convenience; not authoritative. Leave it out if the authority is not known.

## #VulnerabilityReporting

VulnerabilityReporting describes how security vulnerabilities can be reported and how they are handled by the project.

`bug-bounty-available` **boolean** _Required_

Specifies whether a bug bounty program is offered.

`reports-accepted` **boolean** _Required_

Indicates whether this project currently accepts vulnerability reports.

`advisories` **array[[DocumentReference](#documentreference)]**

Machine-readable security advisories published by the project, one entry per feed, such as CSAF provider metadata or an OSV feed. A feed may include VEX statements on whether releases are affected. `location` for CSAF feeds is the provider metadata document; for OSV feeds it should be a listing of the records, such as a Git repository or an index of record IDs.

`bug-bounty-program` **[URL](#url)**

Path to a page providing details about any bug bounty program.

`comment` **string**

Additional comments or instructions about vulnerability reporting.

`contact` **[Contact](#contact)**

Point of contact for reporting vulnerabilities. This may be a single person or a mailgroup.

`in-scope` **array[string]**

A list of issues or components that are covered by the vulnerability reporting process.

`out-of-scope` **array[string]**

A list of issues or components not covered by the vulnerability reporting process.

`pgp-key` **string**

The PGP public key for secure communication.

`policy` **[URL](#url)**

Path to a page containing rules for security-related disclosures.


## Aliases

The following aliases are used throughout the schema for consistency.

### `Date`

Date is a date in the format YYYY-MM-DD

- **Type**: `string`
- **Format**: `date`
- **Value**: `^\d{4}-\d{2}-\d{2}$`

---

### `Email`

Email is a valid email address

- **Type**: `string`
- **Value**: `^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$`

---

### `EntityIdentifier`

EntityIdentifier is an identifier for a legal entity, written as scheme:value, such as LEI:XXXXXXXXXXXXXXXXXXXX

- **Type**: `string`
- **Value**: `^[A-Za-z][A-Za-z0-9-]*:[^\s]+$`

---

### `PackageURL`

PackageURL is a Package URL (PURL, ECMA-427) without a version, such as pkg:npm/foobar

- **Type**: `string`
- **Value**: `^pkg:[A-Za-z][A-Za-z0-9.+-]*/[^@\s]+$`

---

### `SchemaVersion`

SchemaVersion is a version string in the format X.Y.Z

- **Type**: `string`
- **Value**: `^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$`

---

### `URL`

URL is a web URL beginning with http:// or https://

- **Type**: `string`
- **Value**: `^https?://[^\s]+$`

---


[Assessment]: #assessment
[Attestation]: #attestation
[Contact]: #contact
[Date]: #date
[DocumentReference]: #documentreference
[Email]: #email
[EntityIdentifier]: #entityidentifier
[Header]: #header
[License]: #license
[Link]: #link
[PackageURL]: #packageurl
[Project]: #project
[ProjectDocumentation]: #projectdocumentation
[ProjectRepository]: #projectrepository
[ReleaseAttestation]: #releaseattestation
[ReleaseDetails]: #releasedetails
[Repository]: #repository
[RepositoryDocumentation]: #repositorydocumentation
[SchemaVersion]: #schemaversion
[SecurityPosture]: #securityposture
[SecurityTool]: #securitytool
[SecurityToolIntegration]: #securitytoolintegration
[SecurityToolResults]: #securitytoolresults
[Steward]: #steward
[URL]: #url
[VulnerabilityReporting]: #vulnerabilityreporting