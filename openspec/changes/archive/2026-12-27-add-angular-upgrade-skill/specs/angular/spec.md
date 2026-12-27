# Spec Delta

## MODIFIED Requirements

### Requirement: Triggering
The skill SHALL trigger for work on Angular (version 2 or newer) applications and libraries, and for creating new Angular applications. It MUST NOT trigger for upgrades to another Angular major version, for AngularJS 1.x or for other frameworks.

#### Scenario: Work in an Angular project
- **WHEN** the user asks for a settings page in a project that depends on `@angular/core`
- **THEN** the skill triggers

#### Scenario: New Angular app
- **WHEN** the user asks to create a new Angular app
- **THEN** the skill triggers

#### Scenario: Upgrade to another major
- **WHEN** the user asks to upgrade an Angular 18 project to Angular 22
- **THEN** the skill does not trigger, because the `angular-upgrade` skill covers it

#### Scenario: React project
- **WHEN** the user asks for a new page in a React project
- **THEN** the skill does not trigger

#### Scenario: AngularJS project
- **WHEN** the user asks to fix a controller in an AngularJS 1.x project
- **THEN** the skill does not trigger
