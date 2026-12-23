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
| `default` | a release waits seven days; minor, patch and digest updates are merged once CI is green, between 7:00 and 21:59 in Berlin; a major is assigned to twiesing |
| `weekly` | for sites and applications, where a merge deploys: updates on Saturdays, the minor, patch and digest ones in one pull request |
| `astro` | Astro's majors together with its integrations', TypeScript below 7 |

A repository adds its own next to `extends`: `packageRules` and
`customManagers` are appended to the presets', and a later rule wins; a
plain option, such as `schedule` or `minimumReleaseAge`, replaces the
preset's.

Two kinds of update do not wait: a security fix, which also comes on any
day and in a pull request of its own, and a release whose registry names
no date, such as an image on ghcr.io.

Renovate learns of a security fix from GitHub: the repository needs
Dependabot alerts enabled, and the app read access to them. Without them a
security fix waits like any other release.

Renovate merges only what CI has checked: a repository
without CI on pull requests gets the pull requests and merges them by
hand. The Renovate app must be allowed to access the repository.
