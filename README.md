# fieldoo_flutter

# Fieldoo
Setup: `flutter create . --org com.Fieldoo --project-name Fieldoo` (adds android/ios folders), then
`flutter pub get && flutter gen-l10n && flutter run`.

Structure: core/ (theme, di, router, l10n, shared widgets) + features/<name>/{domain,data,presentation}.