---
name: angular
description: Builds and changes Angular (v2+) applications using guidance that matches the project's exact version, from Angular 16 to 22, with every route lazy loaded. Use for any work in a project that depends on @angular/core, such as components, templates, routing, signals, forms, services, HTTP, SSR, styling or testing, and for creating a new Angular app. Do not use for upgrading to another Angular major version (use angular-upgrade), for AngularJS (1.x) or for other frameworks such as React or Vue.
---

# Angular

This skill adds three rules to the Angular team's official guidance: put the project's own rules first, match the project's version, and lazy load every route. The official guidance is in `.upstream/`, for Angular 21 and 22. For Angular 16 to 20, notes in `references/` say what differs from the v21 guidance.

Follow instructions in this order:

1. The user's request
2. The project's rules
3. This file
4. The version notes in `references/`
5. The official guidance

**Upgrades:** to move a project to another Angular major version, use the `angular-upgrade` skill instead of this one. If it is not installed, tell the user, and point to the official guide at https://angular.dev/update-guide.

## 1. Check the project's own rules

Do this before giving advice or writing code. Project rules are the skills and instruction files that belong to the project you are working on. Existing code is not a rule, even if it uses a pattern that this skill advises against.

**Find them.** In each folder from the one you are changing up to the project's root, look for these, and use all that exist:

- `CLAUDE.md` or `AGENTS.md`
- `.claude/skills/*/SKILL.md` or `.agents/skills/*/SKILL.md`

Search the disk, including hidden folders. Don't rely on your list of loaded skills, because a project skill that is also named `angular` may be missing from it. Read the descriptions of the skills you find, then read in full those that are relevant to the task. Ignore installed copies of this skill. If project rules disagree with each other, the one nearest to the code you are changing wins.

**Compare them** with this file, the version notes and the official guidance, once you have read those in step 3 and before you write code. Look only at topics the task needs:

| Who covers the topic | What to do |
|---|---|
| Only the project | Follow the project's rule |
| Only this skill or the official guidance | Follow the skill or guidance |
| Both, and they agree | Follow them |
| Both, and they conflict | Ask the user |

**When they conflict,** stop before writing code. Describe both rules and ask which to use, with the project's rule as the default. Ask about all conflicts together, including conflicts with the rules in step 4. The order above sets the default answer; it is not a reason to skip the question.

- Don't ask if the user's request or an earlier answer already settles it.
- If you can't ask, or the user has no preference, follow the project's rule and mention the conflict in your reply.

A project rule can't make a missing API available. If it needs an API that the project's Angular version lacks, don't use that API, and tell the user which version it requires.

## 2. Find the Angular version

Do this before giving advice or writing code. Use the first of these that exists:

1. The `version` in `node_modules/@angular/core/package.json`, in the folder nearest to the code you are changing. In a monorepo, look in the app's folder first, then its parents.
2. The version of `@angular/core` in the lockfile.
3. The range for `@angular/core` in `package.json`.

`ng version` can report a globally installed CLI, so don't rely on it for the project's version.

## 3. Read the guidance for that version

| Project's version | Read, in this order |
|---|---|
| 22 or newer | [v22 developer guide](.upstream/v22/angular-developer/SKILL.md) |
| 21 | [v21 developer guide](.upstream/v21/angular-developer/SKILL.md) |
| 20 | [v20 notes](references/v20.md), then the v21 developer guide |
| 19 | [v19 notes](references/v19.md), then the v21 developer guide |
| 18 | [v18 notes](references/v18.md), then the v21 developer guide |
| 17 | [v17 notes](references/v17.md), then the v21 developer guide |
| 16 | [v16 notes](references/v16.md), then the v21 developer guide |
| 15 or older | The v16 notes, then the v21 developer guide. Tell the user that this version is not fully supported |

- The developer guide links to references by topic. Read the ones the task needs.
- Where the notes and the v21 guidance disagree, follow the notes. The v21 examples use APIs that older versions lack, so check each one against the notes before you copy it.
- Read one version only. Don't mix them, and don't read notes for another version.

**To create an app,** use Angular 22 unless the user asks for another version:

- 22: [v22 new app guide](.upstream/v22/angular-new-app/SKILL.md)
- 21: [v21 new app guide](.upstream/v21/angular-new-app/SKILL.md)
- 16 to 20: "Creating an app" in that version's notes. Don't use the new app guides, because older CLIs lack some of their options.

Once the app exists, repeat step 2 and use the table above for the version that was installed.

**For more detail on Angular 16 to 20,** use the docs that the notes link to. Don't use angular.dev without a version, even where the v21 guidance links to it, because it describes the latest release.

**If the folder in `.upstream/` is empty,** the official guidance has not been fetched. Tell the user, and give them this command to run in the repo that contains this skill:

```sh
git submodule update --init
```

Then continue with the project's rules, this file and the version notes. For the rest, use the docs that the notes link to, or https://angular.dev on Angular 21 or newer.

### Check that an API exists before using it

Never use an API that the project's version lacks. Check when:

- the project is not on Angular 21 or 22, because the official guidance was written for a different version
- the guidance or the notes give a minimum version, such as "requires Angular v22.2" or "from 17.1"

To check, search for the API in the installed package's type definitions, such as `node_modules/@angular/core`. Template syntax such as `@boundary` is not in the type definitions, so compare version numbers instead. If the API is missing, use an alternative that the project's version has.

### Avoid preview APIs on versions older than 21

On Angular 20 and older, don't introduce an API that is in developer preview or experimental in the project's version. The notes list them with stable alternatives. Use one only if:

- the user asks for it
- a project rule requires it
- the project already uses that API
- it is `@defer` on Angular 17, which step 4 asks for

On Angular 21 and newer, follow the official guidance.

## 4. Lazy load every route

Every route that renders a component is lazy, including the landing page, child routes and the not-found page. Make a route eager only if the user explicitly asks for it, or if that is the outcome of a conflict with a project rule in step 1.

```ts
// app.routes.ts
export const routes: Routes = [
  {path: '', loadComponent: () => import('./home/home').then((m) => m.Home)},
  {path: 'admin', loadChildren: () => import('./admin/admin.routes').then((m) => m.adminRoutes)},
  {path: '**', loadComponent: () => import('./not-found/not-found').then((m) => m.NotFound)},
];

// admin/admin.routes.ts
export const adminRoutes: Routes = [
  {path: 'users', loadComponent: () => import('./users/users').then((m) => m.Users)},
  {path: 'audit', loadComponent: () => import('./audit/audit').then((m) => m.Audit)},
];
```

- Use `loadComponent` for a single page and `loadChildren` for an area with several pages.
- Don't set `component` on a route. The official guidance recommends eager landing pages in `loading-strategies.md`, and shows eager routes in `define-routes.md`, `data-resolvers.md`, `route-guards.md` and `show-routes-with-outlets.md`. Convert those examples.
- Don't import a lazy component statically anywhere else, including through a barrel file. That moves it back into the main bundle.
- Angular 13 and older have no `loadComponent`. Use `loadChildren` with an NgModule.
- Routes defined only inside a unit test may be eager.

**Existing eager routes:** leave them as they are unless the user asks you to convert them, but mention them in your reply.

### Defer heavy content

On Angular 17 or newer, put heavy content that is not visible on first load, such as a chart far down the page, in a `@defer` block. Never defer content that is visible on first load, such as the main heading or hero image.

### Verify

After adding or changing routes, run `ng build` and check that each new lazy route has its own entry under "Lazy chunk files". If one is missing, find the static import that pulls it into the main bundle and remove it, or tell the user why it must stay. If you can't run the build, say that lazy loading was not verified.
