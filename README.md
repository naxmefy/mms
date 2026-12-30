# mms

> merchandise management system

`mms` aims to become an extensible, modular merchandise management system written in Rust.
It is at an early stage: the first milestone is a local inventory managed from the command line.

- [Roadmap](ROADMAP.md)
- [Architecture decision records](docs/adr/README.md)
- [Glossary](docs/glossary.md)
- [Documentation](https://mms.nax.me)

## Release notes

With [git-cliff](https://git-cliff.org/) 2.14 installed, run `make changelog` in a full
clone with tags to generate `CHANGELOG.md`. Use Conventional Commits such as
`feat(tui): init (#24)`. Changes are grouped by type and scope.
Squash commit numbers link to pull requests and references such as `Closes #2`
in commit bodies link to issues.

To prepare a release, check out the pushed version tag (for example `v0.1.0`) and run
`make release-draft` with an authenticated [GitHub CLI](https://cli.github.com/).
The draft contains only that version's notes and attaches the full `CHANGELOG.md`.
Review and publish it on GitHub Releases.

Run `bash tests/changelog.sh` to test both targets offline with a temporary Git history.

## License

See [LICENSE](LICENSE).
