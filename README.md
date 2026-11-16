# mise-savant

A [mise](https://mise.jdx.dev) tool plugin for [Savant](https://github.com/savant-build/savant-core),
installed from the [GitHub releases](https://github.com/savant-build/savant-core/releases).

Savant requires Java, which this plugin does not install. Make sure `java` is available, e.g. via mise.

## Usage

```sh
mise plugin install savant <repo-url>
mise ls-remote savant
```

```toml
# mise.toml
[tools]
java = "temurin-21"
savant = "2.2.0"
```

```sh
mise install
sb --version
```

After extracting the release, the plugin replaces the archive's `bin/sb` with `share/sb` from this repo.

Set `GITHUB_TOKEN` (or `GH_TOKEN`) to avoid GitHub API rate limits.

Linux and macOS only.

## Development

```sh
mise plugin link savant .
mise install savant@2.2.0
mise exec java@temurin-21 savant@2.2.0 -- sb --version
```
