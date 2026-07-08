---
name: flutter-design
description: Interactive Material Design documentation app built with Flutter Web.
---

# Flutter Design - Agent Configuration

## Project Overview
This is a Flutter Web application that serves as interactive documentation
for Material Design widgets. Users can browse widgets by category, modify their
properties in real-time via controls, preview the result inside a phone mockup,
and copy the generated Dart source code.

## Memory System
All persistent project knowledge is stored in `.agents/memory/`.
**Before starting any task, read the relevant memory files below.**

| File | Purpose | Read When |
|---|---|---|
| [project-context.md](memory/project-context.md) | Tech stack, architecture, design decisions | Always |
| [conventions.md](memory/conventions.md) | File naming, BLoC patterns, code style | Writing any code |
| [widget-registry.md](memory/widget-registry.md) | List of implemented widgets and their status | Adding/modifying widgets |
| [implementation-plan.md](memory/implementation-plan.md) | Full implementation plan with steps | Starting new work or reviewing scope |

## Available Skills
| Skill | Command | Purpose |
|---|---|---|
| [new-widget](skills/new-widget/SKILL.md) | `/new-widget` | Research and implement a new widget documentation entry |

## Key Rules
- No emojis anywhere in the application
- Material Design 3 dark theme throughout
- English language for all UI labels and descriptions
- Use BLoC pattern for all widget configuration state
- Generated code must be valid, directly copy-pasteable Dart code
