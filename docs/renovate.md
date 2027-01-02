# Renovate presets

What the repositories share of their Renovate configuration. A repository
extends the presets it needs in its `renovate.json`:

```json
{
  "$schema": "https://docs.renovatebot.com/renovate-schema.json",
  "extends": [
    "github>hueske-digital/workflows//renovate/default#v1",
    "github>hueske-digital/workflows//renovate/weekly#v1",
    "github>hueske-digital/workflows//renovate/astro#v1"
  ]
}
```

| Preset | |
|---|---|
| `default` | a release waits seven days, except a patch of Node.js or of an official image; minor, patch and digest updates, and on Mondays the refreshed lock files, are merged once CI is green, between 7:00 and 21:59 in Berlin; a major comes on the first Saturday of the month between 7:00 and 11:59 and is assigned to fabianhueske and twiesing |
| `weekly` | for sites and applications, where a merge deploys: updates on Saturdays between 7:00 and 11:59 in Berlin, the minor, patch and digest ones in one pull request, the refreshed lock files in another; patches of Node.js and of official images on any day, in one pull request |
| `astro` | Astro's majors together with its integrations', TypeScript below 7 |

A repository adds its own next to `extends`: `packageRules` and
`customManagers` are appended to the presets', and a later rule wins; a
plain option, such as `schedule` or `minimumReleaseAge`, replaces the
preset's.

Three kinds of update do not wait: a security fix, which also comes on any
day and in a pull request of its own; a patch of Node.js or of an official
image (`node`, `docker.io/library/caddy`), for which Renovate gets no
security alert, and which `weekly` brings on any day, in one pull request;
and a release whose registry names no date, such as an image on ghcr.io.
Another publisher's image on Docker Hub waits, as does any minor: from
26.15.0, 26.16.1 is a minor.

The version in a Dockerfile's `npm install -g pnpm@12.30.1` is updated with
the `packageManager` of `package.json`, in one pull request. It has to be a
full version: `pnpm@12` stays as it is.

The hosted Renovate visits an active repository about every four hours: a
window shorter than that misses some of them for a week, a major for a
month. Renovate's limit of two new pull requests an hour (`prHourlyLimit`)
does not hold for majors, which it could hold back past their window.

Refreshing the lock files updates the indirect dependencies. It has no
release date Renovate could wait for, so the package manager has to hold
back what is too young: a pnpm project sets `minimumReleaseAge: 10080`
(minutes, seven days) in its `pnpm-workspace.yaml`, and a Cargo project on
Rust 1.100 or later `global-min-publish-age = "7 days"` under `[registry]`
in its `.cargo/config.toml`. With an older Rust CI alone decides.

Renovate learns of a security fix from GitHub: the repository needs
Dependabot alerts enabled, and the app read access to them. Without them a
security fix waits like any other release. With them Renovate does not wait,
and lifts the package manager's wait: in a pnpm project for the fixed
version, by an entry in `minimumReleaseAgeExclude`; in a Cargo project for
that whole `cargo update`. A fix that needs other new releases, as Next.js
does with its `@next/*` packages, fails in pnpm until those are added to
`minimumReleaseAgeExclude` by hand.

Renovate merges only what CI has checked: a repository
without CI on pull requests gets the pull requests and merges them by
hand. The Renovate app must be allowed to access the repository.
