# Action Plan: Professional Flutter + AI Agent (Antigravity / Gemini) Environment Setup on Fedora KDE

This guide takes a **fresh Fedora KDE Plasma installation** and configures a clean, fast, professional Flutter & Android development stack optimized for AI-assisted coding with **Google Antigravity**, **Gemini CLI**, and the official **Dart & Flutter MCP Server**.

## 0. Target Directory & Architecture Strategy

To avoid root permission errors, SELinux/Snap confinement headaches, and broken `PATH` lookups for AI agents, all developer SDKs will live cleanly inside your user home directory:

```
~/development/
├── flutter/                # Official Flutter SDK (Git clone - clean & fast upgrades)
├── android-sdk/            # Android SDK, platform-tools, cmdline-tools, emulators
└── projects/               # Your Flutter codebases (e.g., indrive_tracker/)

~/.local/bin/               # User CLI binaries (Antigravity CLI `agy`, etc.)
~/.gemini/                  # Shared config & MCP server definitions for Antigravity & Gemini CLI

```

> **Why avoid Snap for Flutter on Fedora?**
>
> On Fedora, Snap confinement can interfere with Android SDK paths, USB `adb` devices, and AI agent tool execution (`dart mcp-server`). Installing Flutter via official Git clone into `~/development/flutter` is faster, officially supported, and completely friction-free.

## Phase 1: System Update & Core Fedora Dependencies

Open **Konsole** (KDE's terminal) and ensure you are running in `bash` (Fedora's default shell).

### 1.1 Update Fedora

```
sudo dnf upgrade --refresh -y

```

*(If a new Linux kernel was installed, reboot before proceeding to Phase 2.)*

### 1.2 Install Core Dev Tools, Java JDK, Android Tools & Flutter Linux Desktop Dependencies

Installing the Linux desktop build dependencies (`clang`, `cmake`, `ninja-build`, `gtk3-devel`) allows you to run your Flutter app **natively on your Fedora KDE desktop** with instant sub-second Hot Reload during UI development—even before launching an Android emulator!

```
sudo dnf install -y \
  git curl wget unzip zip xz tar which file \
  clang cmake ninja-build pkgconf-pkg-config \
  gtk3-devel libstdc++-devel mesa-libGLU \
  java-21-openjdk-devel \
  android-tools \
  sqlite

```

### 1.3 Configure Git Identity

```
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --global init.defaultBranch main

```

## Phase 2: Hardware Virtualization (KVM) & Physical Android Phone Debugging

### 2.1 Enable KVM Acceleration (For Fast Android Emulators)

Without KVM, Android emulators are painfully slow. Verify CPU virtualization support and grant your user KVM access:

```
# 1. Check CPU virtualization (output must be > 0)
egrep -c '(vmx|svm)' /proc/cpuinfo

# 2. Install QEMU/KVM packages
sudo dnf install -y qemu-kvm libvirt virt-install bridge-utils

# 3. Enable libvirtd and add your user to the kvm & libvirt groups
sudo systemctl enable --now libvirtd
sudo usermod -aG kvm,libvirt "$USER"

```

*(Note: You must log out and log back into KDE Plasma—or reboot—for group permissions to take effect.)*

### 2.2 Install `scrcpy` (Mirror & Control Your Real Android Phone on KDE)

Testing your ride-hailing app on a **real Android phone** is faster and uses zero RAM compared to an emulator. `scrcpy` displays your phone screen on your Fedora desktop over USB or Wi-Fi:

```
sudo dnf copr enable -y zeno/scrcpy
sudo dnf install -y scrcpy

```

**On your Android phone:**

1. Go to *Settings > About Phone* and tap *Build Number* 7 times to unlock *Developer Options*.

2. Go to *Developer Options* and enable **USB Debugging** (and optionally **Wireless Debugging**).

3. Plug in via USB, accept the RSA prompt on your phone, and test with `adb devices` and `scrcpy`.

## Phase 3: Install Flutter SDK (Clean Git Installation)

```
mkdir -p ~/development
cd ~/development

# Clone the official Flutter stable branch
git clone https://github.com/flutter/flutter.git -b stable

```

*(Optional Pro Tip for later: If you ever maintain multiple projects on different Flutter versions, you can add **FVM - Flutter Version Management** via `dart pub global activate fvm`. For a fresh start, direct stable Git clone is optimal.)*

## Phase 4: Install the Android SDK Toolchain

Choose **Path A** (Recommended — easiest emulator management & includes Android Studio's bundled JDK/SDK Manager) OR **Path B** (Ultra-lightweight CLI-only if your laptop has limited RAM/disk).

### Path A: Android Studio (Recommended)

1. Download **JetBrains Toolbox** (best way to manage and auto-update Android Studio on Fedora KDE with automatic `.desktop` menu entries) or download Android Studio directly from [developer.android.com/studio](https://developer.android.com/studio).

2. If using the official `.tar.gz`:

   ```
   # Extract to /opt (adjust filename to match your downloaded archive)
   sudo tar -xzf ~/Downloads/android-studio-*.tar.gz -C /opt/
   # Launch the setup wizard
   /opt/android-studio/bin/studio
   
   ```

3. Inside Android Studio's **Welcome Wizard**:

   * Choose **Standard** installation (installs SDK into `~/Android/Sdk` — or set it to `~/development/android-sdk`).

   * Create a KDE desktop entry via **Tools > Create Desktop Entry...**.

4. Open **Settings (or More Actions) > SDK Manager > SDK Tools** tab and ensure these are checked and installed:

   * **Android SDK Command-line Tools (latest)** *(Critical for `flutter doctor`)*

   * **Android SDK Platform-Tools**

   * **Android SDK Build-Tools**

   * **Android Emulator**

5. Open **Device Manager** and create one Android Virtual Device (e.g., *Pixel 8 / API 35* with x86_64 Google Play image).

### Path B: Lightweight CLI-Only Android SDK (No Android Studio Needed)

If you want to code purely in **Antigravity / VS Code** without installing Android Studio:

1. Download the latest Linux **Command line tools only** zip from [developer.android.com/studio#command-line-tools-only](https://developer.android.com/studio#command-line-tools-only).

2. Set up the exact directory structure Google requires (`cmdline-tools/latest/`):

   ```
   mkdir -p ~/development/android-sdk/cmdline-tools
   unzip ~/Downloads/commandlinetools-linux-*.zip -d ~/development/android-sdk/cmdline-tools
   mv ~/development/android-sdk/cmdline-tools/cmdline-tools ~/development/android-sdk/cmdline-tools/latest
   
   ```

3. After configuring `PATH` in Phase 5, install the required SDK components:

   ```
   sdkmanager --install \
     "platform-tools" \
     "platforms;android-35" \
     "build-tools;35.0.0" \
     "emulator" \
     "system-images;android-35;google_apis;x86_64"
   
   ```

## Phase 5: Professional `PATH` & Environment Variables Configuration

Add a clean, dedicated environment block to the bottom of your `~/.bashrc` (adjust `ANDROID_HOME` to `~/Android/Sdk` if you used Android Studio's default path in Path A).

```
cat << 'EOF' >> ~/.bashrc

# ==========================================
# Flutter, Dart, Android & AI Dev Toolchain
# ==========================================
export JAVA_HOME="/usr/lib/jvm/java-21-openjdk"

# NOTE: Change to "$HOME/Android/Sdk" if Android Studio installed there
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"

export FLUTTER_ROOT="$HOME/development/flutter"
export CHROME_EXECUTABLE="/usr/bin/google-chrome-stable" # Optional for Flutter Web

# Prepend/Append tools cleanly to PATH
export PATH="$HOME/.local/bin:$FLUTTER_ROOT/bin:$HOME/.pub-cache/bin:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH"
EOF

# Reload shell profile immediately
source ~/.bashrc

```

### Verify & Accept Android Licenses

```
# Pre-download Flutter artifacts & Dart SDK
flutter precache

# Point Flutter explicitly to your Android SDK (if needed)
flutter config --android-sdk "$ANDROID_HOME"

# Accept all Android SDK licenses (type 'y' for all)
flutter doctor --android-licenses

# Run full diagnostic
flutter doctor -v

```

Ensure **Flutter**, **Android toolchain**, and **Linux toolchain** all show green `[✓]` checkmarks!

## Phase 6: Install Node.js & Your AI Agent Stack (Antigravity + Gemini CLI)

### 6.1 Install Node.js (Required for Gemini CLI & Flutter Agent Skills)

```
sudo dnf install -y nodejs npm

# Configure npm global prefix in your home directory (avoids needing sudo for npm -g)
mkdir -p ~/.npm-global
npm config set prefix '~/.npm-global'
echo 'export PATH="$HOME/.npm-global/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc

```

### 6.2 Install Google Antigravity CLI (`agy`)

The official Linux installer drops a standalone native binary into `~/.local/bin/agy` and integrates cleanly with KDE's KWallet for Google Sign-In:

```
curl -fsSL https://antigravity.google/cli/install.sh | bash

```

Open a new terminal (or run `source ~/.bashrc`) and verify:

```
agy --version

```

### 6.3 Install Google Antigravity Desktop / IDE (Visual Agent Workspace)

1. Visit [**antigravity.google/download**](https://antigravity.google/download) and download the **Linux x64** tarball for Antigravity Desktop / Antigravity IDE.

2. Extract it cleanly to `/opt` and link it into your KDE Application Launcher (or use the community-maintained Fedora COPR if you prefer DNF updates: `sudo dnf copr enable pehlivanu/antigravity-ide && sudo dnf install antigravity-ide`).

3. Inside Antigravity IDE (or VS Code if used alongside), install the official extensions:

   * **Dart** (`Dart-Code.dart-code`)

   * **Flutter** (`Dart-Code.flutter`)

   * **Error Lens** (inline static errors)

### 6.4 Install Gemini CLI (`gemini`)

```
npm install -g @google/gemini-cli
gemini --version

```

Run `gemini` once to authenticate with your Google account (or set `export GEMINI_API_KEY="your_key"` in `~/.bashrc` if using an API key from Google AI Studio).

## Phase 7: Supercharge Antigravity & Gemini for Flutter (MCP Server + Official Skills)

This is the **secret weapon** for ultra-fast, low-bug Flutter development with AI agents. Instead of guessing widget trees or outdated pub.dev APIs, the **official Dart & Flutter MCP Server** lets Antigravity and Gemini:

* Run static analysis & auto-fix compiler errors

* Inspect the live running Flutter widget tree & fix layout overflows

* Search `pub.dev` for compatible packages and manage `pubspec.yaml`

* Execute unit/widget tests and read exact failure outputs

### 7.1 Configure the Global Dart & Flutter MCP Server

Create or update `~/.gemini/settings.json` (used by Gemini CLI) and `~/.gemini/config/mcp_config.json` (used by Antigravity CLI):

```
mkdir -p ~/.gemini/config

cat << 'EOF' > ~/.gemini/settings.json
{
  "mcpServers": {
    "dart": {
      "command": "dart",
      "args": ["mcp-server"]
    }
  }
}
EOF

cp ~/.gemini/settings.json ~/.gemini/config/mcp_config.json

```

### 7.2 Scaffold Your Flutter Project & Install Official Flutter/Dart Agent Skills

Once your environment is verified, create the project and equip the workspace with the official Google Flutter & Dart agent skills:

```
mkdir -p ~/development/projects
cd ~/development/projects

# Create the Flutter app
flutter create --org com.rideledger --platforms=android,linux ride_ledger
cd ride_ledger

# Configure project-local MCP for Antigravity
mkdir -p .agents
cp ~/.gemini/config/mcp_config.json .agents/mcp_config.json

# Install official Flutter & Dart Agent Skills into .agents/skills/
npx skills add flutter/agent-plugins --skill '*' --agent universal --yes
npx skills add dart-lang/skills --skill '*' --agent universal --yes

# Initialize Git repository
git init
git add .
git commit -m "chore: initial Flutter project with Dart MCP and agent skills"

```

### 7.3 Add Your Project Context File (`GEMINI.md` / `AGENTS.md`)

Copy the `requirements_and_user_stories.md` file into `docs/requirements_and_user_stories.md` inside your project, and create a `GEMINI.md` (symlinked to `AGENTS.md`) at the project root that tells Antigravity & Gemini:

* Architecture rules (Feature-first clean architecture, Riverpod + Drift + Excel + Share Plus)

* Offline-first & Dark-mode priority

* Mandatory rule: *"Always run `dart analyze` and `flutter test` via the Dart MCP server before considering any User Story complete."*

## Phase 8: Final Pre-Flight Verification Checklist

Run through this quick checklist in Konsole before writing your first feature:

| Check | Command | Expected Result | 
| ----- | ----- | ----- | 
| **1. Flutter & Dart** | `flutter doctor -v` | `[✓]` Flutter, `[✓]` Android toolchain, `[✓]` Linux toolchain | 
| **2. Linux Quick-Run** | `flutter devices` | Shows `Linux (desktop)` (plus Android phone/emulator if connected) | 
| **3. KVM Hardware Accel** | `ls -la /dev/kvm` | Readable/writable by your user (in `kvm` group) | 
| **4. Physical Phone (Optional)** | `adb devices` | Shows your phone ID as `device` (not `unauthorized`) | 
| **5. Dart MCP Server** | `dart mcp-server --help` | Outputs Dart MCP server options without error | 
| **6. Antigravity CLI** | `agy` (inside `ride_ledger/`) | Launches interactive agent session; recognizes `dart` MCP tools | 
| **7. Gemini CLI** | `gemini` (then type `/mcp`) | Lists `dart` MCP server as connected and active | 

## Recommended Next Action (Once Setup Passes)

Once all 7 checks pass, launch `agy` (or open `ride_ledger` in Antigravity Desktop/IDE) and execute an **iterative Epic-by-Epic prompt strategy**:

1. **Sprint 1:** Ask Antigravity to read `docs/requirements_and_user_stories.md` and implement the Drift SQLite schema (`RI`) + Vehicle Config (`HU-01`) + Unit tests for all financial KPI formulas.

2. **Sprint 2:** Implement Shift Tracking (`HU-02`, `HU-03`, `HU-04`) + Fuel & Expense fast logging (`HU-05`, `HU-06`).

3. **Sprint 3:** Implement the Profitability Dashboard (`HU-08`) + History (`HU-09`).

4. **Sprint 4:** Implement Multi-Sheet `.xlsx` Export (`HU-10`) + WhatsApp/Email Share Sheet (`HU-11`) + Backup (`HU-12`), then build a release APK (`flutter build apk --release`) to install directly on your friend's and her brother's Android phones!