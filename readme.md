# SMTP2Graph

> SMTP2Graph is a robust, versatile and lightweight multiplatform application that will run an SMTP server which relays messages over Microsoft 365/Exchange Online using the Microsoft Graph API.

[![GitHub Last Release](https://img.shields.io/github/v/release/SMTP2Graph/SMTP2Graph?style=for-the-badge)](https://github.com/SMTP2Graph/SMTP2Graph/releases)
[![GitHub Last Release Date](https://img.shields.io/github/release-date/smtp2graph/smtp2graph?style=for-the-badge)](https://github.com/SMTP2Graph/SMTP2Graph/releases)
[![GitHub Sponsors](https://img.shields.io/github/sponsors/smtp2graph?style=for-the-badge&logo=githubsponsors)](https://github.com/sponsors/SMTP2Graph)
[![GitHub Repo stars](https://img.shields.io/github/stars/smtp2graph/smtp2graph?style=for-the-badge&logo=github&color=E3B341)](https://github.com/SMTP2Graph/SMTP2Graph/stargazers)
[![Docker pulls](https://img.shields.io/docker/pulls/smtp2graph/smtp2graph?style=for-the-badge&logo=docker)](https://hub.docker.com/r/smtp2graph/smtp2graph)

## Documentation
[Full documentation](https://www.smtp2graph.com) | [Installation](https://www.smtp2graph.com/#/installation)

## What is it

SMTP2Graph is an SMTP server that will send messages over the Microsoft 365/Exchange Online platform. You don't need a userlicense for this, but you need to create an application registration in Entra ID (Azure AD) and assign it the desired permissions.

## Features

- SMTP AUTH support (PLAIN and LOGIN)
- TLS support
- IP whitelist
- FROM whitelist
- Rate limiter
- Brute force protection
- No issues with SPF/DKIM/DMARC (it's handled by M365)

## Support the project

If you like this project, please consider supporting its development.

[![GitHub Sponsors](https://img.shields.io/badge/Sponsor-Github?style=for-the-badge&logo=githubsponsors&label=GitHub)](https://github.com/sponsors/SMTP2Graph)
[![Paypal donation](https://img.shields.io/badge/Donate-2997D8?style=for-the-badge&logo=paypal&label=Paypal)](https://paypal.me/roelvbdev)

## Building a Windows MSI installer

Windows builds rely on the WiX Toolset (candle.exe and light.exe). Run the steps below from an elevated PowerShell prompt on Windows after installing WiX:

1. Install dependencies and build the standalone executable:
   ```powershell
   npm install
   npm run build-binaries
   ```

2. Create an MSI that bundles the executable, default configuration, and documentation:
   ```powershell
   npm run build-msi
   ```

The MSI is written to `dist/smtp2graph-<version>-x64.msi` and installs SMTP2Graph into `Program Files\SMTP2Graph` with a Start Menu shortcut. The `dist` folder lives at the repository root next to `readme.md` (for example, `C:\path\to\SMTP2Graph\dist` on Windows after running the build commands).

If you are browsing the repo on GitHub, the folder is visible at `https://github.com/<owner>/SMTP2Graph/tree/<branch>/dist` (replace `<owner>` and `<branch>` with your account and branch). When using the **Build Windows MSI** workflow, download the installer from the run’s **Artifacts** section—the artifact name mirrors the folder contents from `dist/`.

### Downloading a ready-made MSI via GitHub Actions

If you prefer not to install WiX locally, you can trigger the **Build Windows MSI** workflow from the Actions tab. It will build the executable, package the MSI with the bundled documentation and config sample, and expose the installer as a downloadable artifact named `smtp2graph-x64-msi` (or the selected platform) once the job completes.
