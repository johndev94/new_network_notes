# Set up Obsidian on another PC

Pull the shared repository and close this vault in Obsidian before running setup. From the repository root in PowerShell, run:

```powershell
.\Vault-Setup\Setup-Obsidian.ps1
```

The script prints the vault path, appearance changes, installed Templater version, and rule count. Make sure the printed path is the folder you open as a vault. Existing notes are not retroactively filled by Templater.

1. Reopen the repository folder in Obsidian and check **Settings â†’ Community plugins â†’ Templater** is enabled.
2. Open **Settings â†’ Templater â†’ File creation** and enable **Trigger Templater on new file creation**. Recent versions require you to enable it and review the prompt separately on each device. Confirm **Template matching mode** is **Folder templates**. Older versions show **Enable folder templates** instead.
3. For appearance, verify **Dark Moss** under **Settings â†’ Appearance â†’ Themes** and **clear-headings** under **CSS snippets** if colors are still missing.

If Windows reports that scripts are disabled, use an approved PowerShell session or set up Obsidian manually. Install Dark Moss in **Appearance**, then copy `Vault-Setup/clear-headings.css` to the vault's `.obsidian/snippets` folder and enable it in **CSS snippets**. In Templater, set **Template folder location** to `John/Templates` and add the following rules for each person. Replace `NAME` with `John`, `Sami`, or `Sean`.

| Folder | Template |
| --- | --- |
| `NAME/Notes` | `NAME/Templates/NAME - Reference Note.md` |
| `NAME/Call Logs` | `John/Templates/Calls.md` |
| `NAME/Bug Report` | `NAME/Templates/NAME - Bug Report.md` |

Right-click **Notes**, **Call Logs**, or **Bug Report** under John, Sami, or Sean and choose **New note**. Calls get a London timestamp and go into that person's month folder.

[Templater](https://github.com/SilentVoid13/Templater) Â· [Dark Moss theme](https://github.com/sergey900553/obsidian_githublike_theme)
