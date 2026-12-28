<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/icon_dark.svg">
  <img src="docs/icon.svg" width="112" height="112" alt="Byte Rider Plugin Library icon">
</picture>

# Byte Rider Plugin Library

**All BYTE plugins for JetBrains Rider, from one address.**

<b>English</b> · <a href="README.tr.md">Türkçe</a>

</div>

## Plugins

| Plugin | What it does | Rider |
|---|---|---|
| [FBX Diff Viewer](https://github.com/sertacdincel-byte/rider-fbx-diff#readme) | 3D view and side-by-side diff of FBX models | 2026.2+ |
| [FairyGUI Preview](https://github.com/sertacdincel-byte/rider-fairygui-preview#readme) | Live preview and visual diff of FairyGUI components | 2026.2+ |
| [Luban Table Viewer](https://github.com/sertacdincel-byte/rider-luban-table-viewer#readme) | Luban binary data as tables, with a row-by-row diff | 2026.2+ |
| [Merge Without Checkout](https://github.com/sertacdincel-byte/rider-merge-without-checkout#readme) | Merge Git branches without checking them out | 2026.3+ |
| [Plastic Log](https://github.com/sertacdincel-byte/rider-plastic-log#readme) | Unity Version Control log, branches and merges in Rider | 2026.3+ |
| [Unity Scene Diff](https://github.com/sertacdincel-byte/rider-unity-scene-diff#readme) | Readable diffs of Unity scenes and prefabs | 2026.3+ |

## Install

1. In Rider, open **Settings → Plugins**, click the **⚙** icon at the top and choose **Manage Plugin Repositories…**
2. Press **+**, paste this address and press **OK**:

   ```
   https://raw.githubusercontent.com/sertacdincel-byte/byte-rider-plugin-library/main/updatePlugins.xml
   ```

3. In the **Marketplace** tab, search for a plugin by name and press **Install**. To see only this library, click the filter icon, choose **Repository** and pick this address.
4. Restart Rider.

Updates of the plugins you install this way arrive through Rider.

## Already using a plugin from its own address?

Nothing changes: it keeps getting updates from there. Rider remembers the address each plugin was installed from, so adding this library does not switch it over.

To switch, add the library address first. Then, for each plugin, open **Settings → Plugins → Installed**, select it, and under **Additional Info** set **Updates from** to the library address. Remove the old addresses only after that.

**Older versions, from before 28 December 2026,** have other plugin ids, so Rider does not offer the new ones as updates. Install each plugin once from this library and restart Rider: the new version takes the place of the old one and gets its updates from here.

## Development

`updatePlugins.xml` is generated; do not edit it. `./update.ps1` (PowerShell 7) rebuilds it from the latest release of every plugin in `plugins.json`, and stops without writing if any of them has a problem. `./publish.ps1` runs it and pushes the result; each plugin's `release.ps1` calls it after a release. To add a plugin, add its id and repository to `plugins.json` and a row to both READMEs.

Do not rename this repository, its branch or the file: installed plugins look for updates at that exact address.
