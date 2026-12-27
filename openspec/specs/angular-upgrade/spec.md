# angular-upgrade Specification

## Purpose

Defines when the Angular upgrade skill applies and how an agent moves a project from one Angular major to a later one: check libraries first, upgrade one major at a time, verify each, and keep the app's behavior.

## Requirements

### Requirement: Triggering
The skill SHALL trigger for moving an Angular project to a later major version, including planning or assessing such a move. It MUST NOT trigger for ordinary Angular work, for AngularJS 1.x or for other frameworks.

#### Scenario: Upgrade request
- **WHEN** the user asks to upgrade an Angular 16 project to Angular 22
- **THEN** the skill triggers

#### Scenario: Feasibility question
- **WHEN** the user asks whether their Angular 18 project can move to Angular 22
- **THEN** the skill triggers, and the agent reports its findings without changing the project

#### Scenario: Ordinary Angular work
- **WHEN** the user asks for a new page in an Angular project
- **THEN** the skill does not trigger

#### Scenario: React upgrade
- **WHEN** the user asks to upgrade a React project
- **THEN** the skill does not trigger

### Requirement: Supported versions
The skill SHALL support any starting major from 16 to 21 and any later target up to 22. If the user names no target, it SHALL use 22. For any other start or target, the agent MUST say that the skill does not support it and change nothing.

#### Scenario: No target named
- **WHEN** the user asks to upgrade an Angular 19 project without naming a version
- **THEN** the target is Angular 22

#### Scenario: Earlier target
- **WHEN** the user asks to go from Angular 18 to 20
- **THEN** the agent stops at Angular 20

#### Scenario: Start is too old
- **WHEN** the project runs Angular 14
- **THEN** the agent says that the skill supports Angular 16 and later, and changes nothing

### Requirement: Unsupported target warning
If the Angular team no longer supports the target version, the agent SHALL say so before it starts.

#### Scenario: Target is out of support
- **WHEN** the user asks to upgrade to Angular 20
- **THEN** the agent warns that Angular 20 no longer gets security fixes, and still follows the user's choice

### Requirement: Project rules in upgrades
The skill SHALL give the project's rules priority over its own, as the `skill-format` spec defines.

#### Scenario: Project has a commit convention
- **WHEN** the project's `AGENTS.md` sets a commit message format
- **THEN** the agent uses it for the upgrade commits

#### Scenario: Project rule conflicts with the skill
- **WHEN** a project rule says to run optional code conversions during upgrades
- **THEN** the agent asks which rule to use, with the project's rule as the default

### Requirement: Preflight
Before changing anything, the agent SHALL check that the Git tree is clean, that the installed Node.js version suits every step, and that build, tests and lint run. It MUST report problems and existing failures, and MUST NOT discard uncommitted work. The upgrade SHALL happen on a branch other than the default one.

#### Scenario: Uncommitted changes
- **WHEN** the project has uncommitted changes
- **THEN** the agent stops and asks the user to commit or set them aside

#### Scenario: Baseline already fails
- **WHEN** two tests fail before the upgrade
- **THEN** the agent reports them, asks whether to continue, and does not count them as new failures later

#### Scenario: Unsuitable Node.js version
- **WHEN** Node.js 20 is installed and the target is Angular 22
- **THEN** the agent says which version is needed before it starts

#### Scenario: No tests
- **WHEN** the project has no tests
- **THEN** the agent warns that only the build can show problems

### Requirement: Library check
Before any upgrade, the agent SHALL find, for each third-party library that depends on Angular, a published version that declares support for each major on the path. If every library has one, the agent MUST add those versions to the plan and MUST NOT ask for a manual review of libraries.

#### Scenario: All libraries are compatible
- **WHEN** every library has a compatible version for each major from 17 to 22
- **THEN** the plan lists the versions, and the agent does not ask for a library review

#### Scenario: Library does not depend on Angular
- **WHEN** the project uses a date library with no dependency on Angular
- **THEN** the check leaves it out

### Requirement: Manual review of incompatible libraries
If a library has no compatible version for at least one major on the path, or this cannot be determined, the agent MUST NOT start the upgrade until the user has reviewed it. The agent SHALL report all such libraries together, with the majors affected and the options available. If it cannot ask, it MUST stop after reporting.

#### Scenario: No version for the target
- **WHEN** a library's latest version supports only Angular 20 and the target is 22
- **THEN** the agent changes nothing, names the library and majors 21 and 22, and offers to replace it, remove it, override its peer dependency or stop at Angular 20

#### Scenario: Only an intermediate major is missing
- **WHEN** a library supports Angular 18 and 20 but has no version for 19
- **THEN** the agent asks for a review before it starts

#### Scenario: Only an older version accepts the major
- **WHEN** a library's newest version supports up to Angular 21, and only an older version with the range `>=16` accepts 22
- **THEN** the agent does not plan a downgrade, and asks for a review of the library

#### Scenario: Private package
- **WHEN** a private library cannot be looked up in the registry
- **THEN** the agent treats it as needing review

#### Scenario: Non-interactive session
- **WHEN** a library needs review and the agent cannot ask
- **THEN** the agent reports the library and does not start the upgrade

### Requirement: Agreed plan
The agent SHALL present one plan before it starts, covering the majors, library versions, Node.js version and known manual work, and get the user's agreement once. If it cannot ask and nothing needs a decision, the request to upgrade counts as agreement.

#### Scenario: Plan accepted
- **WHEN** the user accepts a plan from Angular 16 to 22
- **THEN** the agent does not ask again before each major

#### Scenario: Non-interactive session with no open decisions
- **WHEN** the agent cannot ask, preflight passes and all libraries are compatible
- **THEN** it reports the plan and starts

### Requirement: One major at a time
The agent SHALL upgrade through every major on the path in order, using Angular's official automated migrations for each, then apply the manual changes that the official update guide lists for that major and that affect the project. It MUST NOT bypass dependency conflicts by force without the user's agreement.

#### Scenario: Several majors
- **WHEN** the project goes from Angular 16 to 22
- **THEN** it passes through 17, 18, 19, 20 and 21

#### Scenario: Unexpected dependency conflict
- **WHEN** an update stops because of a peer dependency conflict that the library check did not find
- **THEN** the agent stops and asks, and does not force the update

#### Scenario: Nx workspace
- **WHEN** the project is an Nx workspace
- **THEN** the agent upgrades with Nx's own migration command

### Requirement: Verification after each major
After each major, the agent SHALL run the build, tests and lint that the project has, and commit once there are no failures beyond the baseline. It SHALL then continue without asking. If it cannot fix a new failure without changing the app's behavior, it MUST stop and report it.

#### Scenario: Checks pass
- **WHEN** build, tests and lint pass on Angular 18
- **THEN** the agent commits and continues to Angular 19

#### Scenario: New failure that needs a decision
- **WHEN** a test fails on Angular 19 and the only fix changes what the user sees
- **THEN** the agent stops, explains the failure, and does not start Angular 20

#### Scenario: Test is not weakened
- **WHEN** a test that passed before the upgrade fails
- **THEN** the agent does not delete, skip or loosen it to make it pass

### Requirement: Behavior is preserved
The upgrade SHALL keep the app's behavior. The agent MUST keep the settings that the migrations add for this, and MUST NOT run optional code conversions during the upgrade.

#### Scenario: Change detection in Angular 22
- **WHEN** the migration to Angular 22 adds `ChangeDetectionStrategy.Eager` to components
- **THEN** the agent keeps it

#### Scenario: Optional migration is offered
- **WHEN** an update offers the optional migration to the new build system
- **THEN** the agent does not run it, and lists it at the end

#### Scenario: Conversion that is not optional
- **WHEN** the update to Angular 21 converts templates to block control flow by itself
- **THEN** the agent keeps the result and mentions it in the report

### Requirement: Optional conversions
Once the target version is reached and verified, the agent SHALL list the optional conversions that the version offers and the project could use. It MUST run only those the user picks, and verify and commit each one separately.

#### Scenario: User picks two
- **WHEN** the user picks standalone components and signal inputs
- **THEN** the agent runs those two, with build, tests and a commit after each

#### Scenario: Agent cannot ask
- **WHEN** the session is non-interactive
- **THEN** the agent lists the conversions and runs none

### Requirement: Final report
The agent SHALL end with a report of the versions reached, library changes, manual changes, anything not verified, and remaining deprecations. If it stopped early, the report MUST name the last major that passed its checks and the reason for stopping.

#### Scenario: Completed upgrade
- **WHEN** the project reaches Angular 22 without end-to-end tests
- **THEN** the report lists the changes and says that behavior in the browser was not verified

#### Scenario: Stopped early
- **WHEN** the agent stops at a failure on Angular 20
- **THEN** the report says that Angular 19 was the last version to pass, and what blocks Angular 20
