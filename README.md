# Lumina

> A modern **midnight-blue** theme for VS Code with a **cyan** accent — dark & light,
> semantic highlighting, and a fully themed workbench, terminal, and git decorations.

Lumina works in **VS Code, Cursor, Windsurf, and VSCodium**.

## Variants

| Theme               | Mode  | Vibe                                   |
|---------------------|-------|----------------------------------------|
| **Lumina Midnight** | Dark  | Deep blue-black, calm, cyan highlights |
| **Lumina Daylight** | Light | Clean cool-white, crisp contrast       |

## Features

- 🎨 **Designed palette** — a small, consistent color system, not random per-token picks.
- 🧠 **Semantic highlighting** — uses the language server's real understanding of your code.
- 🖥️ **Full workbench theming** — editor, sidebar, tabs, status bar, panels, menus, widgets.
- 🌈 **Bracket pair colorization** — six cycling accent colors.
- 💻 **Themed integrated terminal** — full 16-color ANSI palette.
- 🔀 **Git decorations & diffs** — added / modified / deleted colors throughout.
- ☀️🌙 **Dark *and* light** from one coherent palette.

## The Palette

**Dark (Lumina Midnight)**

| Role       | Hex        |
|------------|------------|
| Background | `#0e1420`  |
| Foreground | `#c8d3e6`  |
| Accent     | `#22d3ee`  |
| Keyword    | `#82aaff`  |
| String     | `#9ece6a`  |
| Function   | `#7dd3fc`  |
| Type       | `#5eead4`  |
| Number     | `#ff9e64`  |

**Light (Lumina Daylight)**

| Role       | Hex        |
|------------|------------|
| Background | `#f8fafd`  |
| Foreground | `#2b3854`  |
| Accent     | `#0891b2`  |
| Keyword    | `#2563eb`  |
| String     | `#15803d`  |
| Function   | `#1063a6`  |
| Type       | `#0f766e`  |
| Number     | `#b45309`  |

## Install

**From the Marketplace / Open VSX:** search **"Lumina"** in the Extensions view,
install, then pick it via `Ctrl/Cmd+K Ctrl/Cmd+T` → **Lumina Midnight** or
**Lumina Daylight**.

**From source (development):** open this folder in VS Code and press **F5** to launch
an Extension Development Host with the theme loaded. Select it with
`Ctrl/Cmd+K Ctrl/Cmd+T`.

## Recommended settings

For the best look, enable semantic highlighting and bracket colorization (both on by
default in recent VS Code):

```jsonc
{
  "editor.semanticHighlighting.enabled": true,
  "editor.bracketPairColorization.enabled": true,
  "editor.guides.bracketPairs": "active"
}
```

## Tweaking the colors

All colors live in [`themes/`](themes/). Edit a value, save, then reload the
Extension Development Host (`Ctrl/Cmd+R`) to see it instantly. See
[QUICKSTART.md](QUICKSTART.md) for the full dev/publish loop.

## License

[MIT](LICENSE)
