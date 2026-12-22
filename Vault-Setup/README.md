# Set up Obsidian on another PC

Pull the shared repository and close this vault in Obsidian before running setup. From the repository root in PowerShell, run:

```powershell
.\Vault-Setup\Setup-Obsidian.ps1
```

Reopen the repository folder as the vault. If Restricted mode is on, review and enable Templater under Settings → Community plugins. The setup installs missing Templater files from the official release, configures the nine folder rules, and applies Dark Moss, the heading snippet, and the purple accent. It stores those settings locally. Run setup again after changes to the shared setup.

Right-click **Notes**, **Call Logs**, or **Bug Report** under John, Sami, or Sean and choose **New note**. Calls get a London timestamp and go into that person's month folder.

[Templater](https://github.com/SilentVoid13/Templater) · [Dark Moss theme](https://github.com/sergey900553/obsidian_githublike_theme)
