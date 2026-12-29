// This file is only used by `make cuegen`, which names it explicitly.
// It sits outside the spec package directory so that validation, the OpenAPI and docs generators, and the editor never load it.
//
// #SecurityInsightsType is #SecurityInsights without its conditional rules. `cue exp gengotypes` reads the conditional `project!` there as always required, which drops `omitempty` from the Go field. Keep these three fields in step with #SecurityInsights, and validate files against #SecurityInsights, never this definition.
package spec

// SecurityInsights defines a schema that projects can use to report information about their security in a machine-processable way. The data tracked within this specification is intended to fill the gaps between simplified solutions such as SECURITY.md and comprehensive automated solutions such as SBOMs. In that gap lay elements that must be self-reported by projects to allow end-users to make informed security decisions.
#SecurityInsightsType: {
	@go(SecurityInsights)

	// header captures high level metadata about the schema.
	header: #Header

	// project describes the overall project. It is nil for a child file until the parent named in `header.project-si-source` has been loaded.
	project?: #Project @go(Project,type=*Project)

	// repository describes the repository this file is published in. It may be nil for a parent file.
	repository?: #Repository @go(Repository,type=*Repository)
}
