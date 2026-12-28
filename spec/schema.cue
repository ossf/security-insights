package spec

import (
	"time"
)

@go("si")

// URL is a web URL beginning with http:// or https://
#URL: =~"^https?://[^\\s]+$"

// Email is a valid email address
#Email: =~"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"

// Date is a date in the format YYYY-MM-DD
#Date: time.Format("2006-01-02")

// SchemaVersion is a version string in the format X.Y.Z
#SchemaVersion: =~"^(0|[1-9][0-9]*)\\.(0|[1-9][0-9]*)\\.(0|[1-9][0-9]*)$"

// PackageURL is a Package URL (PURL, ECMA-427) without a version, such as pkg:npm/foobar
#PackageURL: =~"^pkg:[A-Za-z][A-Za-z0-9.+-]*/[^@\\s]+$"

// EntityIdentifier is an identifier for a legal entity, written as scheme:value, such as LEI:XXXXXXXXXXXXXXXXXXXX
#EntityIdentifier: =~"^[A-Za-z][A-Za-z0-9-]*:[^\\s]+$"

// DocumentReference points to a machine-readable document published outside this file, such as a release lifecycle document or a security advisory feed, and names its format. The linked document is authoritative; where it disagrees with this entry, the document prevails.
#DocumentReference: {

	// A URI identifying the document format, such as the versioned schema URI of the format. Example: `https://tc54.org/schemas/cle/cle-1.0.0.schema.json`
	"predicate-uri": string @go(PredicateURI)

	// A web location where the document can be found.
	location: #URL

	// The Package URL (PURL, ECMA-427) of the component the document covers, without a version. Recommended when the document covers a single component and more than one component is released; omit it when the document identifies its components itself. To comply with purl, write any `@` in a name as `%40`, as in `pkg:npm/%40scope/name`.
	purl?: #PackageURL @go(PURL,type=*PackageURL)

	// Additional context about the document.
	comment?: string @go(Comment,type=*string)
}

// Assessment represents the results of a security assessment, including comments, evidence, and date.
#Assessment: {

	// Notes or commentary about the findings or purpose of the assessment.
	comment: string

	// The name or identifier of the assessment artifact.
	name?: string @go(Name,type=*string)

	// The URL where the assessment report or artifact is located.
	evidence?: #URL @go(Evidence,type=*URL)

	// The date the assessment was published.
	date?: #Date
}

// Attestation describes an [in-toto attestation](https://github.com/in-toto/attestation/blob/main/spec/README.md#in-toto-attestation-framework-spec), including its name, location, predicate URI, and any additional comments.
#Attestation: {

	// The name or identifier of the attestation.
	name: string

	// A web location where the attestation can be found.
	location: #URL

	// A URI identifying the attestation’s predicate type. Example: `https://slsa.dev/provenance/v1`
	"predicate-uri": string @go(PredicateURI)

	// Additional context or instructions for using the attestation.
	comment?: string @go(Comment,type=*string)
}

// ReleaseAttestation is an `Attestation` produced for each release. It has the same fields, plus `purl`, and its `location` may include the placeholder `{version}`, as described on `ReleaseDetails`.
#ReleaseAttestation: {

	// The name or identifier of the attestation.
	name: string

	// A web location where the attestation can be found. It may include the placeholder `{version}`, as described on `ReleaseDetails`.
	location: #URL

	// A URI identifying the attestation’s predicate type. Example: `https://slsa.dev/provenance/v1`
	"predicate-uri": string @go(PredicateURI)

	// The Package URL (PURL, ECMA-427) of the component the attestation covers, without a version. A consumer needs it to fill in `{version}` in `location`: it says which component's release version to use, in the form described on `ReleaseDetails`. The attestation names its artifacts in its `subject`, but a consumer cannot read that until it has fetched the attestation. Recommended when more than one component is released. To comply with purl, write any `@` in a name as `%40`, as in `pkg:npm/%40scope/name`.
	purl?: #PackageURL @go(PURL,type=*PackageURL)

	// Additional context or instructions for using the attestation.
	comment?: string @go(Comment,type=*string)
}

// Contact represents a person or entity responsible for the project, including their name, affiliation, and contact details.
#Contact: {

	// The contact person's name.
	name: string

	// Indicates whether this is the first point of contact for inquiries. Only one entry should be marked as primary.
	primary: bool

	// The entity with which the contact is affiliated, such as a school or employer.
	affiliation?: string @go(Affiliation,type=*string)

	// A preferred email address to reach the contact.
	email?: #Email @go(Email,type=*Email)

	// A social media handle or profile for the contact.
	social?: string @go(Social,type=*string)
}

// License identifies a license by its SPDX expression and a link to its text.
#License: {

	// A web address where the license can be found.
	url: #URL

	// The license in [SPDX expression](https://spdx.org/licenses/) format. Example: `Apache-2.0`
	expression: string
}

// Link is a URI paired with a comment explaining what it points to.
#Link: {

	// A link to a resource, not restricted to http/s.
	uri: string

	// Instructions or information about the link.
	comment: string
}

// Steward describes an organization that provides sustained support for the development of this project. While useful for any context, this fits the definition provided by the Cyber Resilience Act, Article 3(14). Naming a steward here records which steward the project works with; it does not by itself assign responsibility to the named entity. The fields are provided by the author of this file for convenience and are not authoritative.
#Steward: {

	// A link to the steward, such as its website.
	uri: string

	// Information about the relationship between this project and its steward.
	comment: string

	// A stable identifier for the steward's legal entity, written as `scheme:value`. Preferred: a Legal Entity Identifier (ISO 17442), written as `LEI:` followed by the 20-character code. Alternatives: an EU VAT number or a national business register ID.
	identifier?: #EntityIdentifier @go(Identifier,type=*EntityIdentifier)

	// URL of the steward's own published statement of the support it provides to this project, such as hosting infrastructure or contributing to development. The statement is the steward's to make; this field links to it.
	declaration?: #URL @go(Declaration,type=*URL)

	// URL of the steward's cybersecurity policy under Cyber Resilience Act Article 24(1). This is separate from `project.vulnerability-reporting.policy`, which says how to report a vulnerability to the project. Several projects may link to the same policy.
	"cybersecurity-policy"?: #URL @go(CybersecurityPolicy,type=*URL)

	// The Computer Security Incident Response Team (CSIRT) designated as coordinator that the steward reports to under Cyber Resilience Act Article 24(3). Link to the CSIRT's own page. Provided by the author of this file for convenience; not authoritative. Leave it out if the CSIRT is not known.
	csirt?: #Link @go(CSIRT,type=*Link)

	// The market surveillance authority the steward cooperates with under Cyber Resilience Act Article 24(2). Link to the authority's own page. Provided by the author of this file for convenience; not authoritative. Leave it out if the authority is not known.
	"market-surveillance-authority"?: #Link @go(MarketSurveillanceAuthority,type=*Link)
}

// The ProjectRepository object describes a repository that is part of a project, including its name, comment, and URL.
#ProjectRepository: {

	// The name or short label of the repository.
	name: string

	// Explanation of the repository purpose or contents and its relation to the rest of the project.
	comment: string

	// The URL where the repository is hosted.
	url: #URL
}

// SecurityInsights defines a schema that projects can use to report information about their security in a machine-processable way. The data tracked within this specification is intended to fill the gaps between simplified solutions such as SECURITY.md and comprehensive automated solutions such as SBOMs. In that gap lay elements that must be self-reported by projects to allow end-users to make informed security decisions.
#SecurityInsights: {
	// The Go type is generated from spec/gotypes/go_types.cue instead; see that file for why.
	@go(-)

	// header captures high level metadata about the schema.
	header: #Header

	// project describes the overall project, including basic info, documentation links, repositories, vulnerability reporting, and security details. Required for single-repository files and for the parent file in a multi-repository project. Omit this field in child files; they inherit it via `header.project-si-source`.
	project?: #Project

	// repository describes repository-related configurations, including status, policies, team members, documentation, license, releases, and security posture. Required for single-repository files and for child files in a multi-repository project (i.e. files that set `header.project-si-source`). Optional in a parent file when project-level information is the only thing the parent contributes.
	repository?: #Repository

	// A file without `header.project-si-source` must carry its own project information.
	if header["project-si-source"] == _|_ {
		project!: #Project
	}

	// A child file that inherits project information must describe its repository, and must not carry its own project.
	if header["project-si-source"] != _|_ {
		repository!: #Repository
		project?:    _|_
	}
}

// The Header object captures high-level metadata about the schema.
#Header: {

	// The date when the document or data was last reviewed.
	"last-reviewed": #Date @go(LastReviewed)

	// The date when the document or data was last updated.
	"last-updated": #Date @go(LastUpdated)

	// The version of the Security Insights schema being used.
	"schema-version": #SchemaVersion @go(SchemaVersion)

	// The canonical URL where this file is published (e.g., a raw file URL in a version control system). It lets readers find the latest version of the file when they hold an outdated copy, such as one from a past release artifact. This is not the project URL — list project URLs in `project.repositories` instead.
	url: #URL @go(URL)

	// Additional information about the schema.
	comment?: string @go(Comment,type=*string)

	// The URL of a parent Security Insights file whose project information this file inherits. Use this when many repositories share one project's data. The URL must be publicly readable and return raw YAML (content-type "text/plain" or "application/yaml"), not an HTML page.
	"project-si-source"?: #URL @go(ProjectSISource,type=*URL)
}

// ProjectDocumentation contains links to various documents related to the project, including design documents, detailed guides, code of conduct, AI contribution policy, quickstart guides, release processes, support policies, and signature verification.
#ProjectDocumentation: {
	// URL to design documentation for this project.
	design?: #URL @go(Design,type=*URL)

	// URL to more extensive or advanced documentation.
	"detailed-guide"?: #URL @go(DetailedGuide,type=*URL)

	// URL to the document outlining contributor and user conduct guidelines.
	"code-of-conduct"?: #URL @go(CodeOfConduct,type=*URL)

	// URL to the project's policy on the use of AI in contributions.
	"ai-contribution-policy"?: #URL @go(AIContributionPolicy,type=*URL)

	// URL to a concise guide to basic functionality for new users.
	"quickstart-guide"?: #URL @go(QuickstartGuide,type=*URL)

	// URL describing how releases are planned, prepared, and published.
	"release-process"?: #URL @go(ReleaseProcess,type=*URL)

	// URL to documentation describing how releases are supported. See [Recommendations for publishing End-of-life dates and support timelines](https://endoflife.date/recommendations) for best practices.
	"support-policy"?: #URL @go(SupportPolicy,type=*URL)

	// URL to documentation explaining how to verify digital signatures on assets.
	"signature-verification"?: #URL @go(SignatureVerification,type=*URL)
}

// VulnerabilityReporting describes how security vulnerabilities can be reported and how they are handled by the project.
#VulnerabilityReporting: {
	// Indicates whether this project currently accepts vulnerability reports.
	"reports-accepted": bool @go(ReportsAccepted)

	// Specifies whether a bug bounty program is offered.
	"bug-bounty-available": bool @go(BugBountyAvailable)

	// Path to a page providing details about any bug bounty program.
	"bug-bounty-program"?: #URL @go(BugBountyProgram,type=*URL)

	// Point of contact for reporting vulnerabilities. This may be a single person or a mailgroup.
	contact?: #Contact @go(Contact,type=*Contact)

	// Additional comments or instructions about vulnerability reporting.
	comment?: string @go(Comment,type=*string)

	// Path to a page containing rules for security-related disclosures.
	"policy"?: #URL @go(Policy,type=*URL)

	// The PGP public key for secure communication.
	"pgp-key"?: string @go(PGPKey,type=*URL)

	// A list of issues or components that are covered by the vulnerability reporting process.
	"in-scope"?: [...string] @go(InScope)

	// A list of issues or components not covered by the vulnerability reporting process.
	"out-of-scope"?: [...string] @go(OutOfScope)

	// Machine-readable security advisories published by the project, one entry per feed, such as CSAF provider metadata or an OSV feed. A feed may include VEX statements on whether releases are affected. `location` for CSAF feeds is the provider metadata document; for OSV feeds it should be a listing of the records, such as a Git repository or an index of record IDs.
	advisories?: [...#DocumentReference] @go(Advisories)
}

// Project describes the overall project, including basic info, documentation links, repositories, vulnerability reporting, and security details.
#Project: {

	// The name of the project.
	name: string

	// A path to the project’s landing page. This may be a project website, a version control system repository, or a project/organization page in the VCS.
	homepage?: #URL @go(HomePage,type=*URL)

	// A URL pointing to a roadmap or schedule for planned features and releases.
	roadmap?: #URL @go(Roadmap,type=*URL)

	// A URL to information about sponsorships, donations, or other funding topics.
	funding?: #URL @go(Funding,type=*URL)

	// An organization that provides sustained support for the development of this project as free and open-source software — a "steward" as defined by the [European Union Cyber Resilience Act, Article 3](https://eur-lex.europa.eu/eli/reg/2024/2847/oj/eng#art_3).
	steward?: #Steward @go(Steward,type=*Steward)

	// A list of 1 or more individuals who have administrative access to the project's resources.
	administrators: [#Contact, ...#Contact] @go(,type=[]Contact)

	// A list of 1 or more repositories that are part of this project, including the repository this file is published in.
	repositories: [#ProjectRepository, ...#ProjectRepository] @go(Repositories,type=[]ProjectRepository)

	// An object describing how security vulnerabilities can be reported and how they are handled by the project.
	"vulnerability-reporting": #VulnerabilityReporting @go(VulnerabilityReporting)

	// the project's documentation resources
	documentation?: #ProjectDocumentation @go(Documentation,type=*ProjectDocumentation)
}

// SecurityToolIntegration describes how a security tool is integrated into the repository, including whether it is used in scheduled processes, continuous integration, or during the release process.
#SecurityToolIntegration: {
	// Indicates whether the tool is used in a scheduled process or supports on-demand execution.
	adhoc: bool

	// Indicates whether the tool is used in the continuous integration process.
	ci: bool

	// Indicates whether the tool is run before or during the release process.
	release: bool
}

// SecurityToolResults describes the results of security scans, including those run on-demand, in continuous integration, and during the release process.
#SecurityToolResults: {
	// Results of scheduled or on-demand security scans.
	adhoc?: #Attestation @go(Adhoc,type=*Attestation)

	// Results of security scans run in the continuous integration process.
	ci?: #Attestation @go(CI,type=*Attestation)

	// Results of security scans run in the build and release process. Its `location` may include the placeholder `{version}`, as described on `ReleaseDetails`.
	release?: #ReleaseAttestation @go(Release,type=*ReleaseAttestation)
}

// SecurityTool describes a security-related tool used in the repository, including its name, type, version, rulesets, integration details, and results.
#SecurityTool: {
	// The name of the tool.
	name: string

	// The general category or type of the tool.
	type: "fuzzing" | "container" | "secret" | "SCA" | "SAST" | "other"

	// The version of the tool that is used.
	version?: string @go(Version,type=*string)

	// Additional notes about the tool’s usage or configuration.
	comment?: string @go(Comment,type=*string)

	// The set of rules or configurations applied by the tool. If customization is not enabled, the only value here should be "default".
	rulesets: ["default"] | [...string] @go(,type=[]string)

	// An object describing how the tool is integrated with the project.
	integration: #SecurityToolIntegration @go(Integration)

	// Where to find the tool's scan results, grouped by how they are run (ad hoc, CI, or release).
	results!: #SecurityToolResults @go(Results)
}

// SecurityPosture describes the security posture of the repository, including assessments, champions, and tools.
#SecurityPosture: {
	// An object describing security assessments for the repository.
	assessments: {
		// Results of the contributor team's assessment of software produced by this repository.
		self: #Assessment

		// Results of third-party assessments of software produced by this repository.
		"third-party"?: [...#Assessment] @go(ThirdPartyAssessment)
	}

	// A list of core team members who advocate for continuous improvement of security practices. These individuals may take responsibility for security reviews, training, interfacing with stakeholders on security topics, or other similar activities.
	champions?: [...#Contact]

	// A list of objects describing security-related tools used in the repository.
	tools?: [...#SecurityTool] @go(Tools,type=[]SecurityTool)
}

// RepositoryDocumentation contains links to various documents related to the repository, including contributing guides, dependency management policies, governance documents, and review policies.
#RepositoryDocumentation: {
	// URL to a document outlining the process for contributing to the repository.
	"contributing-guide"?: #URL @go(ContributingGuide,type=*URL)
	// URL to a document outlining the process for managing dependencies in the repository.
	"dependency-management-policy"?: #URL @go(DependencyManagementPolicy,type=*URL)
	// URL to any governance documents regarding roles, responsibilities, processes, and decision-making.
	governance?: #URL @go(Governance,type=*URL)
	// URL to a document outlining the process for reviewing changes to the repository.
	"review-policy"?: #URL @go(ReviewPolicy,type=*URL)
	// URL with information about the repository's security, including the policy for reporting security vulnerabilities.
	"security-policy"?: #URL @go(SecurityPolicy,type=*URL)
}

// ReleaseDetails describes the release process for the repository, including automated pipelines, distribution points, changelogs, licenses, and attestations. The URLs in `changelog`, `license.url` and `attestations[].location`, and in `repository.security.tools[].results.release.location`, may include the placeholder `{version}`. A consumer replaces it with the version of the release it is looking for. Where the entry has a `purl`, that is the version of the component it names, exactly as it appears in the component's Package URL (PURL), such as `1.2.3` for `pkg:npm/foobar@1.2.3` or `v1.2.3` for a Go module. Where there is no `purl`, as in `changelog` and `license.url`, or the PURL version is a digest, as for `oci`, it is the release version as the project publishes it. The project chooses that form and writes the URL to fit it, such as `v{version}` where the version is `1.2.3`. A repository that releases more than one component should set `purl` on each entry that covers a single component, and should use the placeholder in `changelog` and `license.url` only when its components share one version. `{` and `}` are not valid in a URL (RFC 3986), so in these fields `{version}` is always the placeholder. No other placeholders are defined, and no other field takes one.
#ReleaseDetails: {
	// Indicates if the repository uses an automated release pipeline.
	"automated-pipeline": bool @go(AutomatedPipeline)
	// A list of 1 or more links describing where the repository’s releases are distributed. This may be the VCS releases page, a package manager, or other distribution points.
	"distribution-points": [#Link, ...#Link] @go(DistributionPoints,type=[]Link)
	// A URL to the repository’s release changelog. It may include the placeholder `{version}`.
	changelog?: #URL @go(Changelog,type=*URL)
	// Describes the license details specifically for releases. This should be used when the release license differs from the repository license. Its `url` may include the placeholder `{version}`.
	license?: #License @go(License,type=*License)
	// List of attestations for the repository’s releases. Each `location` may include the placeholder `{version}`.
	attestations?: [...#ReleaseAttestation]
	// Machine-readable documents stating lifecycle milestones for the releases of this repository's components, such as end of support, end of security support and end of life, one entry per document. For example, a Common Lifecycle Enumeration (CLE, ECMA-428) document. Complements the prose `project.documentation.support-policy`. Set `purl` on each entry that covers a single component when the repository releases more than one component. This records the project's own published lifecycle; it is not by itself a Cyber Resilience Act support period, which is declared by a manufacturer.
	lifecycle?: [...#DocumentReference] @go(Lifecycle)
}

// The Repository object specifies repository-related configurations, including status, policies, team members, documentation, license, releases, and security posture.
#Repository: {

	// Indicates the repository’s current [Repo Status](https://repostatus.org): the development status of this repository's codebase. For artifacts released by this repository, use `release.lifecycle` instead.
	status: "active" | "abandoned" | "concept" | "inactive" | "moved" | "suspended" | "unsupported" | "WIP"

	// The main URL for this repository.
	url: #URL

	// Indicates whether the repository currently accepts any change requests.
	"accepts-change-request": bool @go(AcceptsChangeRequest)

	// Indicates whether the repository accepts automated or machine-generated change requests.
	"accepts-automated-change-request": bool @go(AcceptsAutomatedChangeRequest)

	// Specifies whether the repository only accepts bug-fixes and not feature work.
	"bug-fixes-only"?: bool @go(BugFixesOnly)

	// Indicates whether the repository universally avoids package dependencies from outside of the project.
	"no-third-party-packages"?: bool @go(NoThirdPartyPackages)

	// A list of 1 or more core team members for this repository, such as maintainers or approvers.
	"core-team": [#Contact, ...#Contact] @go(CoreTeam,type=[]Contact)

	// The license information for this repository.
	license: #License

	// An object describing security-related artifacts, champions, and tooling for the repository.
	security: #SecurityPosture @go(SecurityPosture)

	// Documentation links for the repository, including links to contributing guides, dependency management policies, governance documents, and review policies.
	documentation?: #RepositoryDocumentation @go(Documentation,type=*RepositoryDocumentation)

	// Release describes the release process for the repository.
	release?: #ReleaseDetails @go(ReleaseDetails,type=*ReleaseDetails)
}
