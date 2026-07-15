---
name: svg-card-generator
description: >
  Generate raw, clean, and responsive SVG illustrations representing Flutter
  widgets to be used as preview images inside catalog grid cards.
---

# SVG Card Generator Skill

This skill defines the process for generating custom SVG assets to illustrate Flutter widgets on the "All Components" grid cards.

## Prerequisites
- Target widget must be defined in `widgetCatalog`.
- SVGs must use a dark-theme-friendly Material Design 3 palette.

## Instructions

1. **Design Guidelines**:
   - Keep illustrations clean, simple, and minimalist (similar to Material Design 3 icons/illustrations).
   - Use dynamic paths with soft gradients or flat colors matching MD3 tokens.
   - Backgrounds should be transparent.
   - Recommended colors: Primary (`#6750A4`), Secondary (`#625B71`), Accent/Tertiary (`#7D5260`), Outline (`#79747E`), Container backgrounds (`#211F26`).

2. **SVG Specifications**:
   - Use `viewBox="0 0 120 80"` to keep cards unified.
   - Ensure paths are clean, avoiding unnecessary nested groups or generic generator metadata (like Illustrator or Inkscape namespaces).
   - Output must be raw XML SVG.

3. **File Output**:
   - Save the generated SVG inside the directory `assets/vectors/` with the snake_case name of the route (e.g. `assets/vectors/container.svg`, `assets/vectors/elevated_button.svg`).

4. **Integration**:
   - Make sure `pubspec.yaml` registers the vector folder:
     ```yaml
       assets:
         - assets/vectors/
     ```
