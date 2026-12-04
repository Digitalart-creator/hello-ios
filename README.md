# HelloiOS — cloud-built iOS starter

A minimal SwiftUI app plus a **free GitHub Actions macOS build pipeline**.
No Mac hardware needed to build it; no Apple Developer account needed to build
for the Simulator.

## What's here

```
project.yml                         # XcodeGen spec (source of truth for the .xcodeproj)
Sources/HelloiOS/HelloiOSApp.swift  # app entry point
Sources/HelloiOS/ContentView.swift  # UI
.github/workflows/ios.yml           # builds on a GitHub-hosted macOS runner
```

The `.xcodeproj` is **generated**, not committed. That keeps the repo clean and
avoids merge conflicts on the binary project file.

## 1. Push it to GitHub (free CI build)

```bash
cd cloud-mac-starter
git init
git add .
git commit -m "Initial iOS starter"
# create an empty repo on github.com named hello-ios, then:
git remote add origin https://github.com/<your-user>/hello-ios.git
git branch -M main
git push -u origin main
```

The workflow runs on every push. Open the **Actions** tab → **iOS Build** to see
the log. Green check = the app compiled for the iOS Simulator on a real Mac.

> Public repos: macOS runner minutes are **free**.
> Private repos (Free plan): ~$12/month of compute ≈ **193 macOS minutes**.

## 2. Open it in Xcode on a rented Mac

On the cloud Mac (see below), in Terminal:

```bash
brew install xcodegen
git clone https://github.com/<your-user>/hello-ios.git
cd hello-ios
xcodegen generate
open HelloiOS.xcodeproj
```

Then press **⌘R** to run in the Simulator.

## Renting a Mac for hands-on Xcode

| Service | Best for | Price (2026) |
|---|---|---|
| **MacinCloud Pay-As-You-Go** | Learning Xcode, occasional use | from **$1/hour** or $4/day |
| **MacinCloud Managed Server** | Regular use, pre-installed Xcode | from **$25–35/month** |
| **MacStadium** | Teams, root access, bare metal | M2 **$109/mo**, M4 **$149/mo** |
| **AWS EC2 Mac** | Automation, per-second billing | ~**$0.65/hr**, 24-hour minimum |
| **Scaleway Mac mini** | EU, hourly dedicated Mac | hourly, M1–M4 Pro |

For most people the **MacinCloud Pay-As-You-Go** plan is the cheapest way to
actually sit in Xcode. Sign up, pick a server, connect (browser or RDP/VNC),
and Xcode + the iOS Simulator are already installed.

## Notes

- **Why `macos-15-intel`?** GitHub's arm64 macOS runners can sit in a long queue
  under capacity pressure. The Intel pool schedules almost immediately and is
  still free for public repos. Prefer arm64? Change `runs-on` back to `macos-15`.
- Building and running in the **Simulator** needs only a free Apple ID.
- Installing on a **physical iPhone** or shipping to the App Store needs the
  **Apple Developer Program** ($99/year).
- Add tests later by adding a `HelloiOSTests` target to `project.yml` and a
  `xcodebuild test -destination 'platform=iOS Simulator,name=iPhone 16'` step.
