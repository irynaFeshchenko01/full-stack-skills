# Spec Delta

## MODIFIED Requirements

### Requirement: Supported versions
The skill SHALL support Angular 16 to 22. On 21 and 22 it SHALL use only the official guidance for the project's major version. On 16 to 20 it SHALL use the version notes for the project's major version together with the v21 guidance. For other versions it SHALL use the nearest supported major's guidance, and for versions older than 16 it MUST tell the user that the version is not fully supported.

#### Scenario: Angular 22
- **WHEN** the project runs Angular 22.x
- **THEN** the agent uses only the v22 guidance

#### Scenario: Angular 21
- **WHEN** the project runs Angular 21.x
- **THEN** the agent uses only the v21 guidance

#### Scenario: Angular 16 to 20
- **WHEN** the project runs Angular 18.x
- **THEN** the agent uses the v18 notes and the v21 guidance, and no other version's notes

#### Scenario: Older version
- **WHEN** the project runs Angular 15 or older
- **THEN** the agent uses the v16 notes and the v21 guidance, and tells the user that the version is not fully supported

#### Scenario: Newer version
- **WHEN** the project runs Angular 23 or newer
- **THEN** the agent uses the v22 guidance

#### Scenario: New app with no version requested
- **WHEN** the user asks for a new app without naming a version
- **THEN** the agent uses the v22 guidance to create it, then the guidance for the version that was installed

### Requirement: API availability
The agent MUST NOT use an API that the project's Angular version does not provide. When the project is not on Angular 21 or 22, or the guidance or version notes name a minimum version, the agent SHALL check the API against the installed `@angular/core` or the relevant Angular package before using it.

#### Scenario: Guidance is newer than the project
- **WHEN** the project runs Angular 20 and the v21 guidance recommends an API that Angular 20 lacks
- **THEN** the agent uses an alternative that Angular 20 provides

#### Scenario: Minimum minor version
- **WHEN** the project runs Angular 22.0 and the guidance says `@boundary` requires 22.2
- **THEN** the agent does not use `@boundary`

#### Scenario: Minimum minor version in the notes
- **WHEN** the project runs Angular 17.0 and the v17 notes say that `input()` requires 17.1
- **THEN** the agent uses the `@Input` decorator

### Requirement: Official guidance source
The official guidance SHALL come from the Angular team's own repository, linked at an exact commit for each major version it is used from, which are 21 and 22. This repo MUST NOT contain copies of it.

#### Scenario: Fetching the guidance
- **WHEN** a user clones this repo with its submodules
- **THEN** the v21 and v22 guidance is present and identical to the linked commits

#### Scenario: Angular publishes new guidance
- **WHEN** the Angular team updates its skills
- **THEN** the skill keeps using the linked commit until someone updates the link in this repo

## ADDED Requirements

### Requirement: Version notes
The skill SHALL provide notes for each major version from 16 to 20 that say how it differs from the v21 guidance and what to use instead. The agent SHALL read the notes for the project's version before the v21 guidance. Where they disagree, the notes win.

#### Scenario: Notes correct the official guidance
- **WHEN** the project runs Angular 16, the v21 guidance shows `@for` and signal inputs, and the user asks for a list page
- **THEN** the agent uses `*ngFor` and `@Input`

#### Scenario: Topic the notes don't correct
- **WHEN** the project runs Angular 19 and the notes don't correct the v21 guidance on route guards
- **THEN** the agent follows the v21 guidance on route guards

#### Scenario: Official guidance is not fetched
- **WHEN** the project runs Angular 18 and the v21 guidance folder is empty
- **THEN** the agent follows the v18 notes and the docs they link to, and gives the command that fetches the guidance

### Requirement: Documentation for the project's version
On Angular 16 to 20, when the agent needs official documentation, it SHALL use the documentation for the project's major version. It MUST NOT rely on angular.dev without a version, which describes the latest release.

#### Scenario: Version with its own docs site
- **WHEN** the project runs Angular 19 and the agent needs more detail on a topic
- **THEN** it reads the v19 documentation

#### Scenario: Version without a docs site
- **WHEN** the project runs Angular 17, whose docs address redirects to the latest version
- **THEN** the agent reads the v17 documentation from the Angular repository, as the v17 notes say

### Requirement: Preview APIs
On versions older than 21, the agent MUST NOT introduce an API that is in developer preview or experimental in the project's version, unless the user asks for it, a project rule requires it, or the project already uses it. `@defer` on Angular 17 is exempt, because the "Deferred content" requirement covers it.

#### Scenario: Preview API in the official guidance
- **WHEN** the project runs Angular 19, doesn't use `resource`, and the v21 guidance recommends it for loading data
- **THEN** the agent loads the data with a stable API

#### Scenario: Project already uses the API
- **WHEN** the project runs Angular 19 and already loads data with `resource`
- **THEN** the agent may use `resource` for a new page

#### Scenario: Deferred content on Angular 17
- **WHEN** the agent adds a large chart far down a page in an Angular 17 project
- **THEN** it uses `@defer`, although it is in developer preview

### Requirement: New app on an older version
When the user asks for a new app on Angular 16 to 20, the agent SHALL create it with that major version's CLI, and use only options which that CLI supports.

#### Scenario: Older version requested
- **WHEN** the user asks for a new Angular 18 app
- **THEN** the agent creates it with the Angular 18 CLI, and then uses the guidance for Angular 18

#### Scenario: Node.js version is not supported
- **WHEN** the user asks for a new Angular 16 app and the installed Node.js version is not supported by Angular 16
- **THEN** the agent tells the user which Node.js versions are supported
