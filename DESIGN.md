---
version: alpha
name: Homeey Mobile
description: Mobile app for iOS and Android, clear, clean, stroke-free, and easy to use one-handed.
colors:
  primary: "#0F766E"
  on-primary: "#FFFFFF"
  secondary: "#475569"
  surface: "#FFFFFF"
  on-surface: "#111827"
  surface-container: "#F7FAF9"
  error: "#B91C1C"
typography:
  headline-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 28px
    fontWeight: 700
    lineHeight: 1.2
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: 600
    lineHeight: 1.3
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 17px
    fontWeight: 400
    lineHeight: 1.5
  label-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: 600
    lineHeight: 1.25
  label-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: 500
    lineHeight: 1.3
rounded:
  md: 12px
  lg: 20px
  full: 9999px
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  touch-target: 48px
motion:
  state-change:
    duration: 100ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 250ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    typography: "{typography.label-lg}"
    rounded: "{rounded.md}"
    height: 48px
    border: none
  button-secondary:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.primary}"
    typography: "{typography.label-lg}"
    rounded: "{rounded.md}"
    height: 48px
    border: "1px solid #CBD5E1"
  list-item:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.on-surface}"
    typography: "{typography.body-lg}"
    height: 56px
    border: none
  text-field:
    backgroundColor: "{colors.surface-container}"
    textColor: "{colors.on-surface}"
    typography: "{typography.body-lg}"
    rounded: "{rounded.md}"
    height: 48px
    border: none
  tab-bar:
    backgroundColor: "{colors.on-surface}"
    rounded: "{rounded.full}"
    margin: "0 16px 12px 16px"
    border: none
  tab-bar-item:
    backgroundColor: "transparent"
    textColor: "#CBD5E1"
    typography: "{typography.label-sm}"
    height: 52px
    border: none
  tab-bar-item-active:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    typography: "{typography.label-sm}"
    rounded: "{rounded.full}"
    height: 52px
    border: none
  field-error:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.error}"
    typography: "{typography.label-sm}"
    border: none
---

## Overview

An app used on the move, often one-handed. The interface is direct, clean, and simple, with one main action per screen within thumb reach.

## Design Note — Clean, Simple & Minimal Stroke

- **Hindari penggunaan stroke/border pada elemen non-button.** Kartu, input field, chip status, list item, tab bar, banner, dan kontainer **tidak boleh menggunakan garis tepi (`border` / `stroke` / `OutlineInputBorder`)**.
- **Pengecualian khusus tombol:** Tombol sekunder (`OutlinedButton` / `button-secondary`) **diperbolehkan memakai stroke tipis dan rapi (`1px`)** agar hierarki tombol primer vs sekunder tetap jelas.
- **Pemisahan berbasis kontras permukaan & ruang kosong:** Pisahkan seluruh elemen non-button hanya dengan kontras permukaan tonal (`#FFFFFF` vs `#F1F5F4`) dan spasi grid `4px` / margin `16px`.
- **Tampilan bersih, tenang, dan simpel (inspirasi HomeFix on-demand home services):** Header langsung menampilkan lokasi unit, 1 kartu ringkasan kesehatan rumah yang fokus, grid kategori layanan cepat tanpa kartu bersarang, dan bottom sheet (`20px`) untuk pilihan singkat — tanpa gradasi dekoratif, tanpa *glassmorphism/blur*, dan tanpa *drop shadow* berat.

## Colors

- **Primary (`#0F766E`):** main button and active tab.
- **On-primary (`#FFFFFF`):** text and icons on primary surfaces.
- **Secondary (`#475569`):** supporting text and inactive tabs.
- **Surface (`#FFFFFF`) and Surface container (`#F1F5F4`):** screens, cards, secondary buttons, and fields separated purely by tonal contrast (without strokes).
- **On-surface (`#111827`):** primary text and icons.
- **Error (`#B91C1C`):** error messages and critical emergency actions, always paired with clear text.

## Typography

**Plus Jakarta Sans** in five levels. Body text is `17px`. Text follows the font size set in the system (`MediaQuery.textScalerOf`).

| Token | Font Family | Size | Weight | Line Height |
|---|---|---|---|---|
| `headline-lg` | Plus Jakarta Sans | 28px | 700 (Bold) | 1.2 |
| `headline-md` | Plus Jakarta Sans | 20px | 600 (SemiBold) | 1.3 |
| `body-lg` | Plus Jakarta Sans | 17px | 400 (Regular) | 1.5 |
| `label-lg` | Plus Jakarta Sans | 16px | 600 (SemiBold) | 1.25 |
| `label-sm` | Plus Jakarta Sans | 12px | 500 (Medium) | 1.3 |

## Layout

`16px` side margins and a `4px` base grid (`4 / 8 / 16 / 24 / 32`). Every touch target is at least `48px`. Content and fixed buttons respect safe areas. Read `px` as `pt` on iOS and `dp` on Android.

## Elevation & Depth

Flat screens with zero strokes and no decorative shadows on content cards. Only the floating navigation bar (`#111827` capsule floating `12px` above the bottom safe area with a subtle soft lift) and bottom sheet separate from content.

## Iconography

- **Menu & service entry points (`HomeeyMenuIcon`):** bespoke flat, stroke-free rounded vector illustrations using crisp 2-tone split-shade lighting anchored on Homeey's teal-green base (`#14B8A6` lit / `#0F766E` shaded / `#134E4A` deep detail, paired with soft mint `#99F6E4`/`#5EEAD4` and warm amber `#FDE047`/`#F59E0B` pops). Used for the 6 service categories, Warranty, Maintenance Schedule, Community Announcements, WhatsApp Recap / Manager Chat, and Technician cards.
- **Navigation, settings, profile & UI chrome:** **Lucide Icons** (`lucide_icons_flutter`) exclusively for the floating bottom navbar, Profil & settings rows, back buttons, chevrons, form actions, and utility controls.

## Shapes

`12px` radius (`md`) on buttons, cards, and fields; `20px` radius (`lg`) at the top of bottom sheets; `9999px` (`full`) only for compact status pills or indicator dots. All shapes are filled cleanly without border strokes.

## Motion & Micro-interaction

Feedback lands within `100ms` (`ease-out`). Surfaces enter in `250ms` (`cubic-bezier(0.2, 0, 0, 1)`) and leave in `150ms` (`cubic-bezier(0.3, 0, 1, 1)`). Nothing moves purely for decoration. Honor reduced motion (`MediaQuery.disableAnimations`).

## Voice & Content Strategy

- **Tone:** short, warm, and natural everyday Bahasa Indonesia — avoid technical or internal jargon (use *"laporan"* instead of *"tiket"*, *"mode tanpa internet"* instead of *"mode offline / Hive"*, *"sedang dicek pengelola"* instead of *"triase"*, *"catatan perjalanan"* instead of *"log"*).
- **Buttons:** verb plus outcome, as in *"Kirim laporan"*, *"Mulai perbaikan"*, *"Sudah beres"*.
- **Errors:** say what happened and the next step in plain language.
- **Empty states:** explain what will appear there and offer an action.

## Components

- **Floating tab bar:** three to five items with Lucide icon and label inside a stroke-free floating `#111827` capsule (`28px` radius, `16px` horizontal margin, `12px` bottom inset). The active item fills with a `#0F766E` capsule and `#FFFFFF` icon/label. Scrollable tab screens reserve `108px` bottom padding so content clears the floating bar cleanly.
- **Bottom sheet:** `20px` top radius on `#FFFFFF` surface for short choices. Closes by gesture and by button.
- **List item:** `56px` minimum height, flat `#FFFFFF` or `#F1F5F4` tonal container (no borders), whole row tappable and grows naturally with its text.
- **Buttons:** solid `#0F766E` (`button-primary`) for main action, clean `#FFFFFF` with subtle `1px` stroke (`button-secondary`) for secondary action, solid `#B91C1C` for critical SOS action.
- **Text field:** solid `#F1F5F4` fill, `12px` radius, `48px` min height, zero stroke (signal focus through subtle tonal shift and `#0F766E` cursor/label rather than box strokes).

## Do's and Don'ts

- **Do** keep the main action in the lower half of the screen within thumb reach.
- **Do** define a clear pressed state for every control (within `100ms`).
- **Do** separate containers using tonal surface contrast (`#FFFFFF` vs `#F1F5F4`) and whitespace.
- **Don't** use strokes, borders, or outlines on cards, inputs, chips, list items, tab bar, or dividers (only secondary buttons may use a crisp `1px` stroke).
- **Don't** add decorative gradients, blur/glassmorphism, or heavy shadows.
- **Don't** rely on hover.
- **Don't** set fixed heights on text blocks.
