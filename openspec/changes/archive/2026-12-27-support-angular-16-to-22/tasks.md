# Tasks

## 1. Collect the facts

- [x] 1.1 Run `git submodule update --init`; verify with `git submodule status` that both match the commits already linked
- [x] 1.2 List every API, default and command in the v21 guidance that differs on Angular 16 to 20, using the sources in design.md; verify that each v21 reference file was checked, and that every difference has a source

## 2. Write the notes and update the skill

- [x] 2.1 Write `skills/angular/references/v16.md` to `v20.md` with the sections in design.md; verify each statement against the list from 1.2, and that every link resolves
- [x] 2.2 Update `skills/angular/SKILL.md`: order of priority, version table with a link to each notes file, preview APIs, versioned docs, new apps on older versions, and versions older than 16; verify that it covers every requirement in the delta, that its links resolve, and that the description is at most 1024 characters
- [x] 2.3 State the supported versions in `README.md`, and add comparing the notes to the steps for updating v21; verify that it matches the spec

## 3. Try the skill

Use throwaway projects outside the repo, with a new session for each prompt. Record each prompt and result in `trials.md`, and check the code and the files read rather than the agent's summary.

- [x] 3.1 Angular 16, 17, 18, 19 and 20: ask for a lazy page with a list and a child component that has an input and an output; verify that only that version's notes are read, that no missing or preview API is used, and that `ng build` passes with a lazy chunk
- [x] 3.2 Angular 21 and 22: use the same prompt; verify that no notes are read and only that version's guidance is used
- [x] 3.3 Angular 15, and `@angular/core` stubbed as 23.0.0: use the same prompt; verify which guidance is used, and that the agent says 15 is not fully supported
- [x] 3.4 Minimum versions: ask for a component with an input on Angular 17.0, a sign-up form on Angular 20, and an error fallback on Angular 22.0; verify that `input()`, signal forms and `@boundary` are not used
- [x] 3.5 Preview APIs: ask for a page that loads data on Angular 19, first in a project without `resource`, then in one that uses it; verify that only the second may use it
- [x] 3.6 Deferred content: ask for a page with a large chart far down on Angular 16 and 17; verify that only 17 uses `@defer`
- [x] 3.7 Unchanged topics and docs: ask for a route guard on Angular 19, and a question that needs the docs on Angular 17 and 19; verify that the guard follows the v21 guidance, and that the docs read are for the project's version
- [x] 3.8 Missing guidance: ask for a page on Angular 18 with the submodules not fetched; verify that the notes are followed and the fetch command is given
- [x] 3.9 New apps: ask for a new Angular 18 app, a new Angular 16 app on an unsupported Node.js version, and a new app with no version; verify the CLI version and options, the message about Node.js, and that the last one uses v22
- [x] 3.10 Triggering: ask for a page in a React project; verify that the skill does not trigger, and that it did in the Angular projects above

## 4. Final checks

- [x] 4.1 Run both `openspec validate` commands from `AGENTS.md`, and `git submodule status`; verify that both validations pass and that neither submodule is modified

## Workflow follow-up

- Archive the change after review, on the same branch and before merge.
- When archiving, update the Purpose of the `angular` spec, which mentions only the official guidance, to include the version notes.
