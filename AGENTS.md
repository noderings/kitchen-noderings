# Agent instructions

kitchen-noderings is a Test Kitchen driver (Ruby gem) that creates and destroys NodeRings
virtual machines.

## Commands

Run `bundle install` once. Cookstyle is pinned in the `Gemfile` (9.0.0, RuboCop 1.90.0).

| Task | Command |
| --- | --- |
| Full check (Chefstyle + unit tests; what CI runs) | `make check` |
| Lint only | `make lint` |
| Lint one file | `bundle exec rubocop lib/kitchen/driver/noderings.rb` |
| Auto-correct style | `make fmt` |
| One spec file | `bundle exec rspec spec/kitchen/driver/noderings_spec.rb` |
| Enable the pre-push hook | `make hooks` |

`make` only wraps the Rakefile (`bundle exec rake check`). Run `make check` before you
finish; it must pass. Unit tests use the in-memory API in `spec/support/fake_noderings.rb`
and need no token.

## Generated code

`lib/kitchen/driver/noderings/client.rb` and `lib/kitchen/driver/noderings/compute.rb` are
generated copies of the NodeRings API client. The source is `libraries/` in
[noderings-cookbook](https://github.com/noderings/noderings-cookbook); the maintainers
copy it here. Do not edit the copies: a fix (including a lint fix) goes into the cookbook.

## Rules

- Never silence a check (nolint, eslint-disable, noqa, type: ignore, `as any`,
  rubocop:disable) to get green. Fix the cause. A suppression needs the specific rule
  name and a reason, for example
  `# rubocop:disable Lint/SuppressedException -- the socket may already be closed`.
  Unused and unclosed disables fail the lint.
- Do not edit `.rubocop.yml` to make an offense go away.
- Conventional Commits; see `CONTRIBUTING.md`.
