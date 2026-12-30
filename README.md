# Dev4te

**An orchestrator for AI coding agents and a full code editor, in one app.**

Your agents run on your own accounts, next to your code. Dev4te checks their work itself before you see it, and you approve from your computer, tablet or phone.

[![Dev4te, with sample data](docs/dev4te.png)](https://dev4te.app)

[Website](https://dev4te.app) · [Download](https://dev4te.app/download) · [Help](https://dev4te.app/help) · [Pricing](https://dev4te.app/pricing) · [Changelog](https://dev4te.app/changelog)

## What it does

- **Checks run by the app, not by the agent.** Dev4te runs the checks itself, before you see the work.
- **Several agents and accounts, on your subscriptions.** Claude Code, Codex and others, side by side. Dev4te sells no tokens: your agents use your own accounts.
- **A whole editor, not a chat window with files.**
- **Follow and approve from your phone.** The work runs on your computer; the phone is a window onto it.
- **Your real infrastructure, next to the code.**
- **Local and free, without an account.**

## Install

Dev4te has two parts. **The app** is the editor and the window onto your hosts. **The host** runs the agents, terminals and checks, on your computer or on a server; it is a separate download.

| | |
| --- | --- |
| macOS, Windows, Linux | [dev4te.app/download](https://dev4te.app/download) |
| Windows, from the Microsoft Store | [Dev4te in the Microsoft Store](https://apps.microsoft.com/detail/9nwwmp2sbcrs) |
| Android | [Dev4te on Google Play](https://play.google.com/store/apps/details?id=app.dev4te.android) |
| The host, on a Mac or a Linux machine | `curl -fsSL https://dev4te.app/install.sh \| sh` ([read the script](https://dev4te.app/install.sh)) |

### Homebrew (macOS, the app and the host)

```sh
brew tap gt3ro/dev4te https://github.com/gt3ro/dev4te
brew trust gt3ro/dev4te
brew install --cask dev4te
```

Homebrew asks you to trust a tap that is not its own before it installs from it; that is the second line. These three commands install the app and, on a Mac with Apple silicon, the host for your user. A host already on your Mac, installed any way, is left as it is. To take only the app: `HOMEBREW_DEV4TE_NO_HOST=1 brew install --cask dev4te`.

## Free, and what is paid

What runs on your machines costs us nothing, so it costs you nothing: the editor, your host and your agents on your own machines are free, with no account. You pay for what we carry for you. A new account starts with 14 days of Dev4te Pro, with no card. The plans are on the [pricing page](https://dev4te.app/pricing).

## What we can and cannot read

Traffic between your app and your host is encrypted end to end, and backups are encrypted before they leave your host. The source of Dev4te is closed, which is why the scheme is public: [the encryption scheme](https://dev4te.app/security/encryption-scheme), [our privacy promise](https://dev4te.app/privacy-promise).

## This repository

It holds the Homebrew cask (`Casks/`) and this page. Questions and problems: [dev4te.app/contact](https://dev4te.app/contact).

© GT3 Custom SoftDesign S.R.L. · Dev4te. Agents in tune.
