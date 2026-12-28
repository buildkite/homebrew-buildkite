# Buildkite Homebrew Formulae

A collection of [Buildkite](https://buildkite.com/) formulae for [Homebrew](http://brew.sh), a package manager for macOS.

## How do I install these formulae?

`brew install buildkite/buildkite/<formula>`

Or `brew tap buildkite/buildkite` and then `brew install <formula>`.

## Available Formulae

- [`buildkite-agent`](https://github.com/buildkite/agent) (Please see [installation notes](#notes-for-buildkite-agent))
- [Buildkite CLI](https://github.com/buildkite/cli)
- [`terminal-to-html`](https://github.com/buildkite/terminal-to-html)

### Notes for `buildkite-agent`

To install [`buildkite-agent`](https://github.com/buildkite/agent):

```bash
brew install buildkite/buildkite/buildkite-agent
```

Find your agent token on the "Agents" page in Buildkite, then replace `INSERT-YOUR-AGENT-TOKEN-HERE` with it in this command:

```bash
sed -i '' "s/xxx/INSERT-YOUR-AGENT-TOKEN-HERE/g" "$(brew --prefix)/etc/buildkite-agent/buildkite-agent.cfg"
```

To start the agent at login, follow the `brew install` instructions to install the LaunchAgent plist. The agent won’t start until you log in. If you want it to start after a restart without manual intervention, configure your Mac to log in automatically and prevent it from going to sleep.

Using a LaunchAgent instead of a LaunchDaemon does require a user login, but it allows your tests to use GUI tools (such as the iOS Simulator) and avoids any file permissions problems.

You can upgrade the agent using these commands:

```bash
brew update && brew upgrade buildkite-agent
```

## For further information about Homebrew

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
