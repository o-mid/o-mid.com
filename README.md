# Omid Mirzaei

I build AI agents and wallet products where people approve what happens before it happens.

Personal site for Omid Mirzaei. Based in Athens, open to remote.

**Live:** [https://o-mid.github.io/o-mid.com/](https://o-mid.github.io/o-mid.com/)

The custom domain [https://o-mid.com](https://o-mid.com) currently serves a separate site. This repository is the Flutter Web source for the GitHub Pages build.

## Public work

- [SignSight](https://github.com/o-mid/SignSight) — React Native wallet sample. A dApp pairs over WalletConnect. The review sheet shows the request before Reject or Dry-run.
- [Guardrail Agent](https://github.com/o-mid/guardrail-agent) — Type an intent. Go policy checks the plan. A person approves each step before a dry-run.
- [MCP Connector Kit](https://github.com/o-mid/mcp-connector-kit) — TypeScript gateway for Model Context Protocol tools against third-party HTTP APIs.
- [go-sse-relay](https://github.com/o-mid/go-sse-relay) — Accepts one JSON event and fans it out over Server-Sent Events.
- [Contract Ops](https://github.com/o-mid/contract-ops) — Integrations control plane with a Next.js console, Go API and worker, and Postgres.

## Stack

| Piece | Detail |
| ----- | ------ |
| SDK | Flutter **3.38.6** via [FVM](https://fvm.app/) (see `.fvmrc`) |
| Language | Dart |
| State | Riverpod |
| i18n | easy_localization |
| Platforms | Web (primary), plus Android / iOS / desktop folders from Flutter |
| Hosting | Static `build/web` on GitHub Pages (`gh-pages` branch) |

## Requirements

- [FVM](https://fvm.app/) (or Flutter 3.38.6 on your PATH)
- Chrome (or another browser) for `flutter run -d chrome`

## Clone and run

```bash
git clone https://github.com/o-mid/o-mid.com.git
cd o-mid.com

fvm use 3.38.6
fvm flutter pub get

# generated files are gitignored; run this after clone
dart run build_runner build -d
make localization

fvm flutter run -d chrome
```

Without FVM (if you already have Flutter 3.38.6):

```bash
flutter pub get
dart run build_runner build -d
make localization
flutter run -d chrome
```

## Build for production

```bash
fvm flutter build web --release --base-href /o-mid.com/ --no-wasm-dry-run --no-tree-shake-icons
```

For a root-hosted deploy, use `--base-href /` instead.

Output directory: **`build/web`**

Pushes to `main` run `.github/workflows/deploy.yaml` and publish GitHub Pages.

## Content

- `assets/translations/en.json`
- `assets/images/projects/`
- `resume/Omid_Mirzaei_CV.pdf` and `web/resume/Omid_Mirzaei_CV.pdf`

## Commands

| Command | Purpose |
| ------- | ------- |
| `flutter pub get` | Install packages |
| `dart run build_runner build -d` | Generate Riverpod, Freezed, and JSON code |
| `make localization` | Generate easy_localization keys |
| `flutter run -d chrome` | Local web run |
| `flutter build web --release --base-href /o-mid.com/` | Production static build for GitHub Pages |
| `flutter analyze` | Static analysis |
| `flutter test` | Unit tests |

## Author

Omid Mirzaei · Athens · [omidomirzaei@gmail.com](mailto:omidomirzaei@gmail.com)

## License

See [LICENSE.md](LICENSE.md).
