---
name: svg-card-generator
description: >
  Generate raw, clean, and responsive SVG illustrations representing Flutter
  widgets to be used as preview images inside catalog grid cards.
---

# SVG Card Generator Skill

This skill outlines the guidelines, design styles, and exact color codes to produce high-quality, cohesive SVG icons for all component grid cards.

## Prerequisites
- The widget must have a corresponding entry in `widgetCatalog`.
- All output vectors must compile under XML rules (properly closed tags, correct quotes).

## Design System & Style Guide

To maintain a cohesive look across all 62 components, follow these strict style rules:

### 1. Palette Tokens (Material Design 3 Dark Theme)
All SVG elements must utilize the following palette tokens:
- **Primary (Accent)**: `#D0BCFF` (light purple for primary focus elements) or `#6750A4` (deep purple for outlines).
- **Secondary**: `#CCC2DC` (slate gray) or `#625B71` (medium gray).
- **Tertiary**: `#EFB8C8` (soft red/pink for secondary highlights).
- **Surface**: `#1D1B20` (dark background cards).
- **Outline**: `#938F99` (light gray outlines) or `#49454F` (dark gray outlines).
- **Accent Glow**: `#381E72` (shadow/glow effects).

### 2. Composition Techniques
- **Depth (Gradients)**: Avoid flat colors for large shapes. Always use `<linearGradient>` or `<radialGradient>` to transition between dark surfaces (e.g., from `#1D1B20` to `#2A2731`) to give a modern, premium appearance.
- **Dashed Lines (Visual Context)**: Use dashed lines (`stroke-dasharray="4 3"`) with an outline color at lower opacity (`opacity="0.4"`) to illustrate bounds, margins, padding, or alignment boxes.
- **Active State**: For interactive widgets (like `Checkbox`, `Switch`, `Slider`, `Radio`), always illustrate the widget in its **active, selected, or sliding state** (e.g., showing a checked tick or a switch toggled to the right) so its function is instantly recognizable.
- **Simplicity**: Maintain a grid safety margin of 10px on all sides. Use standard primitives (`<rect>`, `<circle>`, `<path>`, `<g>`) with smooth rounding (`rx`, `ry`) to align with Material Design 3 ergonomics.

---

## Technical Specifications
- **Dimensions**: Use `viewBox="0 0 120 80"`. Width and height attributes on the `<svg>` node should be set to `100%` for fluidity.
- **Background**: Must be transparent.
- **Markup Cleanliness**:
  - Do NOT include unnecessary XML editor declarations (`sodipodi`, `inkscape`, etc.).
  - IDs for gradients or clips must be unique to the widget name (e.g., `id="containerGrad"`, `id="switchGrad"`) to prevent collision when multiple SVGs are rendered on the same screen.

---

## Workflow Example (Container Widget)
Here is the reference SVG implementation for `container.svg`:
```xml
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 120 80" width="100%" height="100%">
  <!-- Margin boundary (outer dashed bounds) -->
  <rect x="10" y="10" width="100" height="60" rx="8" fill="none" stroke="#938F99" stroke-dasharray="4 3" stroke-width="1" opacity="0.4"/>
  
  <!-- Container itself (solid box with border radius and fill gradient) -->
  <rect x="25" y="20" width="70" height="40" rx="6" fill="url(#containerGrad)" stroke="#6750A4" stroke-width="2"/>
  
  <!-- Inner child area (padding / child bounds) -->
  <rect x="35" y="28" width="50" height="24" rx="3" fill="#625B71" fill-opacity="0.3" stroke="#625B71" stroke-dasharray="2 2" stroke-width="1"/>
  
  <!-- Centered child node representation -->
  <circle cx="60" cy="40" r="4" fill="#6750A4"/>
  
  <defs>
    <linearGradient id="containerGrad" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#1D1B20"/>
      <stop offset="100%" stop-color="#2D2930"/>
    </linearGradient>
  </defs>
</svg>
```

---

## File Output
- Save the vector inside the `assets/vectors/` directory as `<widget_route_name>.svg`.
- Register the vector path under the `assets` list in `pubspec.yaml`.
