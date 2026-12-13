<!-- jr-brand:start -->
<p align="center">
  <a href="https://jannikreinhard.com/">
    <img src="https://raw.githubusercontent.com/JayRHa/.github/main/assets/readme/brand-header.png" alt="Jannik Reinhard — I help enterprises ship secure AI agents" width="100%">
  </a>
</p>
<p align="center">
  <a href="https://jannikreinhard.com/">Website</a> ·
  <a href="https://www.linkedin.com/in/jannik-r/">LinkedIn</a> ·
  <a href="https://x.com/jannik_reinhard">X</a> ·
  <a href="https://www.youtube.com/@jannikreinhard">YouTube</a>
</p>
<!-- jr-brand:end -->

# Intune app creator

**Type:** Tool or application · **Status:** Community project

## Overview

PowerShell tool for automated creation, packaging, and deployment preparation of Intune Win32 apps.

Packaging a Windows application for Microsoft Intune takes several repetitive steps. I built Intune App Creator to search the Chocolatey catalog, package an application and prepare it for Intune from one workflow.

[Read the original introduction on my blog](https://jannikreinhard.com/2022/08/01/introduction-of-the-chocolatey-intune-app-creator/).

![Intune App Creator start page](assets/startpage.png)

## Quickstart

Use Windows PowerShell 5.1 with WPF. The UI loads MaterialDesignColors and MaterialDesignThemes.Wpf from `libaries/`. The full workflow uses the IntuneWin32App module, Chocolatey and the Microsoft content prep utility. Review these dependencies before running the full workflow.

For example, a fictional app named **Contoso Notes** with package ID `contoso-notes` would have an `install.ps1` setup script and an `install.intunewin` output. This is an illustration. The full creation path can upload to Intune. Use a disposable test tenant and check the package and detection rule before assignment.

```powershell
git clone https://github.com/JayRHa/intune-app-creator.git
cd intune-app-creator
# First inspect the two bundled WPF dependencies and review the setup steps.
Get-ChildItem .\libaries\*.dll | Get-FileHash
# Load and close the window without package installation or sign-in.
.\tests\Window.Tests.ps1
# Full startup can install modules and Chocolatey.
.\Start-IntuneAppCreator.ps1
```

Run the tool on Windows with PowerShell. Review every generated package and test the application with a limited Intune assignment before production deployment.

## Repository Structure

| Path | Purpose |
| --- | --- |
| `Start-IntuneAppCreator.ps1` | Starts the application |
| `modules/` | Packaging, UI and utility functions |
| `xaml/` | WPF interface definitions |
| `libaries/` | Required WPF libraries |

## License

This project is available under the terms in [LICENSE](LICENSE).

<!-- jr-brand-footer:start -->
---

[Articles and guides](https://jannikreinhard.com/) · [Repository index](https://github.com/JayRHa/.github/blob/main/REPOSITORIES.md)
<!-- jr-brand-footer:end -->
