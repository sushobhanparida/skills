# Test fonts (no binaries shipped)

Download the exact OFL family, subsets and weights used by your app into its `test/fonts/`, not this skill. Example Fontsource CDN pattern:

```text
https://cdn.jsdelivr.net/fontsource/fonts/inter@VERSION/latin-400-normal.ttf
https://cdn.jsdelivr.net/fontsource/fonts/inter@VERSION/latin-500-normal.ttf
https://cdn.jsdelivr.net/fontsource/fonts/inter@VERSION/latin-600-normal.ttf
https://cdn.jsdelivr.net/fontsource/fonts/inter@VERSION/latin-700-normal.ttf
```

Resolve and pin `VERSION` before recording your baseline; `latest` is convenient for discovery but is not reproducible. Save as `Inter-Regular.ttf`, `Inter-Medium.ttf`, `Inter-SemiBold.ttf`, `Inter-Bold.ttf`. Download all actual weights; do not disguise Regular as SemiBold. `google_fonts` expects keys such as `google_fonts/Inter-SemiBold.ttf` and family-specific filenames such as `InterTight-Medium.ttf`. Inspect the installed package's generated family code when in doubt.

For ordinary Flutter `fontFamily: 'Inter'`, register the files and weights in pubspec.yaml (see [setup](../../../references/verify-flutter.md)); filenames alone do not register a font. Include the original SIL Open Font License and copyright alongside downloaded fonts in your project, and preserve reserved font-name requirements if modifying them. Check each family's licence; CDN availability is not a licence grant. Inter's [Fontsource page](https://fontsource.org/fonts/inter) and [upstream licence](https://github.com/rsms/inter/blob/master/LICENSE.txt) provide provenance. Use a subset covering your locale, and additional script families when needed. Keep private assets and font binaries out of public skill commits.
