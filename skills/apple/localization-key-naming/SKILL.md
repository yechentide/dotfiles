---
name: localization-key-naming
description: Name new or renamed localization keys in String Catalogs (.xcstrings) using the app's prefix and a consistent screen, purpose, identifier hierarchy. Use when adding localized UI text or reviewing localization key names; do not trigger for translation-only work.
---

# Localization key naming

Use this default shape for application-owned keys:

`<app-initials>.<screen-or-major-category>.<purpose-or-subcategory>.<identifier>`

- Use lowercase letters and digits only within each segment. Separate segments with periods; never use hyphens or underscores.
- Derive the prefix from the app name's initials. In an existing app, use its established prefix consistently (for example, BlockGraver uses `bg`).
- Name the second segment for the screen, feature, or major shared domain (`settings`, `worldmap`, `error`). Name the third for the UI role or smaller domain (`button`, `label`, `dialog`, `accessibility`).
- Make the final segment describe the particular text or action (`deletecache`, `returntomap`).
- Prefer exactly four segments. Add more only when a meaningful nested feature or distinct variant needs them; do not add a segment merely to repeat a screen or UI role.
- Check nearby keys in the relevant catalog before choosing a name. Keep existing vocabulary and avoid collisions. Reuse a key only when its text and meaning are the same in that context.
- Keep Apple or other platform-required keys verbatim, such as `CFBundleName` and `NSPhotoLibraryAddUsageDescription`; the application-owned pattern does not apply to them.
- Apply this convention when creating or renaming keys. Do not rename existing keys across a project unless the user requests a migration.

Examples: `bg.settings.button.deletecache`, `bg.worldmap.button.returntomap`, `bg.error.world.cannotparseworld`.
