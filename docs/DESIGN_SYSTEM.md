# Design System — Pupop

Sistem desain Pupop berbasis token (`tokens.css` dari prototipe) yang dipetakan ke konstanta Dart di `lib/ui/core/config/constants.dart` (`AppColors`, `AppSpacing`, `AppRadius`, `AppMotion`, `AppTypography`, `AppConstants`). Semua nilai desain hidup di satu tempat; `views/` dan `widgets/` hanya mengambil nilai dari token.

## Aturan anti-hardcode di `views/` dan `widgets/`

- Dilarang menulis hex kustom, `rgb()`, atau nilai numerik `px`/`font-size` yang sudah ada di token.
- Dilarang menulis warna, ukuran font, spacing, radius, atau durasi gerak langsung di view/widget.
- Semua nilai diambil dari konstanta design system, mis. `AppColors.primary`, `AppSpacing.md`, `AppRadius.lgAll`, `AppTypography.textSm`.
- Deviasi hex yang ditemukan di inline style prototipe harus dipetakan ke token:

| Hex hardcoded (deviasi prototipe) | Token yang menggantinya |
| --- | --- |
| `#147a84` | `AppColors.primaryDark` |
| `#16a34a` | `AppColors.success` |
| `#dc2626` | `AppColors.danger` |
| `#f9d5d5` | `AppColors.dangerSoft` |
| `#fee2e2` | `AppColors.warningSoft` |
| `#f3f5f6` | `AppColors.background` |

- Font-size hardcoded `26px` dan `28px` dipetakan ke skala tipografi resmi (`displaySm`, `displayMd`) di bawah.

## Mapping `tokens.css` -> `AppColors`

| Token `tokens.css` | Nilai | Konstanta `AppColors` |
| --- | --- | --- |
| `--color-primary` | `#27bec9` | `AppColors.primary` |
| `--color-primary-dark` | `#1ea7b2` | `AppColors.primaryDark` |
| `--color-primary-soft` | `#b8eaef` | `AppColors.primarySoft` |
| `--color-primary-tint` | `#e8f7f8` | `AppColors.primaryTint` |
| `--color-primary-text` | `#0f4c55` | `AppColors.primaryText` |
| `--color-accent-orange` | `#f26d41` | `AppColors.warning` |
| `--color-accent-orange-soft` | `#fff1e8` | `AppColors.warningSoft` |
| `--color-badge-red` | `#ff4d4f` | `AppColors.danger` |
| `--color-badge-popular` | `#ff4d4f` | `AppColors.danger` |
| `--color-badge-new` | `#ff5b5c` | `AppColors.success` |
| `--color-bg` | `#f3f9fa` | `AppColors.background` |
| `--color-surface` | `#ffffff` | `AppColors.surface` |
| `--color-border` | `#e6eff1` | `AppColors.border` |
| `--color-text-primary` | `#0f4c55` | `AppColors.textPrimary` |
| `--color-text-heading` | `#122126` | `AppColors.textHeading` |
| `--color-text-secondary` | `#6f7f86` | `AppColors.textSecondary` |
| `--color-text-muted` | `#9aa7ad` | `AppColors.textMuted` |
| `--color-text-on-primary` | `#ffffff` | `AppColors.onPrimary` |
| `--color-icon-muted` | `#8a989e` | `AppColors.iconMuted` |

## Skala tipografi (font `Poppins`)

| Token `tokens.css` | px | Konstanta `AppTypography` | Keterangan |
| --- | --- | --- | --- |
| `--text-xs` | 11 | `AppTypography.textXs` | |
| `--text-sm` | 12 | `AppTypography.textSm` | |
| `--text-md` | 13 | `AppTypography.textMd` | |
| `--text-base` | 14 | `AppTypography.textBase` | |
| `--text-lg` | 16 | `AppTypography.textLg` | |
| `--text-xl` | 19 | `AppTypography.textXl` | |
| `--text-2xl` | 21 | `AppTypography.text2xl` | |
| hardcode `26px` (deviasi prototipe) | 26 | `AppTypography.displaySm` | Diganti `26px` |
| hardcode `28px` (deviasi prototipe) | 28 | `AppTypography.displayMd` | Diganti `28px` |

## Spacing (kelipatan 4)

| Token `tokens.css` | Nilai | Konstanta `AppSpacing` |
| --- | --- | --- |
| `--space-1` | 4 | `AppSpacing.xs` |
| `--space-2` | 8 | `AppSpacing.sm` |
| `--space-3` | 12 | `AppSpacing.md` |
| `--space-4` | 16 | `AppSpacing.lg` |
| `--space-5` | 20 | `AppSpacing.xl` |
| `--space-6` | 24 | `AppSpacing.xxl` |
| `--space-8` | 32 | `AppSpacing.xxxl` |

## Radius

| Token `tokens.css` | Konstanta `AppRadius` | Keterangan |
| --- | --- | --- |
| `--radius-xs` | `AppRadius.xs` | 6 |
| `--radius-sm` | `AppRadius.sm` | 10 |
| `--radius-md` | `AppRadius.md` | 14 |
| `--radius-lg` | `AppRadius.lg` | 16 |
| `--radius-xl` | `AppRadius.xl` | 20 |
| radius header hero (36px) | `AppRadius.header` | 36 |
| radius header compact (28px) | `AppRadius.headerCompact` | 28 |
| `--radius-pill` | `AppRadius.pill` | 999 |
| sheet (28px) | `AppRadius.sheet` | 28 |

## Minimum touch target

`48.0` (konstanta `AppConstants.minTapTarget`), mengikuti Material.

## Mapping komponen `components.css` -> widget Flutter

| Komponen `components.css` | Widget Flutter |
| --- | --- |
| `.hero-header`, `.hero-header--compact` | `PupopHeroHeader` |
| `.role-tabs`, `.role-tab` | `RoleSegmentedControl` |
| `.status-pill` (`.status-pill--pending`, `--verified`, `--rejected`, `--canceled`), `.badge-pill` | `StatusPillBadge` |
| `.qty-stepper` | `QtyStepper` |
| `.info-callout`, `.callout-amber`, `.map-placeholder` | `PupopCallout` |
| `.qr-box` | `PupopQrDisplay` |
| `.bottom-nav` | `PupopBottomNav` |
| `.card` (dasar: `.summary-card`, `.product-card`, `.mitra-card`, `.cart-item`, `.option-card`, `.row-card`, `.qr-card`, `.mitra-profile`, `.mitra-select-card`, `.detail-card`, `.gallery-card`) | `PupopCard` |
| `.points-banner` | `PupopPointsBanner` |
| `.cart-item` | `PupopCartItem` |
| `.option-card` | `PupopOptionCard` |
| `.steps-list`, `.order-steps`, `.order-step` | `PupopStepsList` |
| `.progress-bar` | `PupopProgressBar` |
| `.sticky-sheet` | `PupopBottomSheet` |
| `.success-hero` | `PupopSuccessHero` |
| `.search-bar` | `PupopSearchBar` |
| `.chip` | `PupopChip` |
| `.btn-pill` (+ modifier `--lg`, `--full`, `--split`) | `PupopButton` |
| `.toggle-row`, `.switch` | `PupopToggleRow` |
| `.check-list` | `PupopCheckList` |
| `.weight-box`, `.weight-presets`, `.preset-btn` | `PupopWeightInput` |
| `.faq-item` | `PupopFaqItem` |
| `.notif-card` (+ `--unread`) | `PupopNotifCard` |
| `.mitra-mini` | `PupopMitraMini` |

## Rencana `test/color_contrast_test.dart`

Menerapkan WCAG 2.1 (luminansi relatif + rasio kontras) dengan ambang minimum **4.5:1**:

- Setiap konstanta warna di `AppColors` diuji terhadap `AppColors.background` dan `AppColors.surface`.
- Warna putih (`AppColors.onPrimary`) diuji terhadap setiap warna token.
- Test gagal (melalui `expect`) bila ada rasio turun di bawah 4.5:1.
- Menambahkan warna baru harus ikut mendaftarkan di test ini.

Contoh implementasi diadopsi dari repo referensi Tilas (`test/color_contrast_test.dart`).
