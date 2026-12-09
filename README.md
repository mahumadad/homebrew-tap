# homebrew-tap

Homebrew formulae for [jAIv](https://github.com/mahumadad/jaiv).

```sh
brew tap mahumadad/tap
brew install jaiv
```

The formula installs `jaiv`, its bash and zsh completions and its man page. It depends on `python@3.15`
and recommends `terminal-notifier` for clickable notifications on macOS.

On Homebrew 7, installing from a tap that is not an official one may ask you to trust it first
(`brew trust mahumadad/tap`). I have not tested this.
