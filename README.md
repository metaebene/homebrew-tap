# Metaebene Homebrew Tap

Homebrew casks for the applications of [Metaebene Applications](https://apps.metaebene.me).

```sh
brew tap metaebene/tap
brew trust metaebene/tap
brew install --cask moneypenny
```

Homebrew loads casks from a tap other than its own only once you trust it (`brew trust`).

| Cask | Application |
| --- | --- |
| `moneypenny` | [Moneypenny](https://apps.metaebene.me/en/moneypenny) – MCP server giving language models read-only access to MoneyMoney |

The applications update themselves (Sparkle); `brew upgrade` is not needed for them.
