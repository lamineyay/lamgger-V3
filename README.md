# Educational Keyboard Monitoring CyberSecurity Research (Undetected Keylogger)

## Overview

This repository contains a Python-based project demonstrating keyboard event capture, local file logging, periodic data transmission, and Windows startup persistence.

**Warning:** The original implementation captures keyboard input system-wide and can transmit captured text to a Telegram bot. This may expose passwords, private messages, and other sensitive information. Do not use it on devices or accounts without explicit authorization.

## Components

- `encode_payload.py` — Constructs and encodes the embedded Python payload.
- `svchost_helper.py` — Decodes and executes the payload, with environment checks and a delay before execution.

## Observed Behavior

The embedded payload:

- Captures keyboard events using `pynput`.
- Buffers captured input and periodically attempts to send it to a configured Telegram bot.
- Writes buffered input to date-named text files under `C:\dailyfiles`.
- Registers a value named `WindowsUpdateHelper` in the current user's Windows Run registry key to launch the script at login.

The loader also checks for certain debugging and analysis environments before executing the payload.

## Security and Privacy

The original implementation uses encoded payloads, analysis-environment checks, and automatic startup persistence. These behaviors can make inspection more difficult and raise security concerns

Encoding is not encryption, and antivirus results should not be described as proof of undetectability for now.

## Responsible Use

Use only in an isolated environment that you own or are explicitly authorized to test. Never collect or transmit other people's private input.

For a safer educational demonstration, replace system-wide keyboard capture with input from a dedicated test window, use synthetic data, remove automatic startup persistence, and make all data transmission explicit and user-controlled.




> **Lab use only.** Use this project only on systems you own or have explicit permission to test. Do not collect other people's keystrokes or transmit real credentials. Run tests in an isolated virtual machine with synthetic input.

## What this project demonstrates

This repository can be used to study Windows persistence indicators, suspicious keyboard-monitoring behavior, obfuscation, and how endpoint security tools report potentially unwanted or malicious behavior.

The original implementation described for this lab includes behaviors that defenders commonly investigate:

- Global keyboard-event monitoring
- Periodic transfer of captured text to a messaging service
- Local text-file output
- A per-user startup entry under `HKCU\Software\Microsoft\Windows\CurrentVersion\Run`
- String obfuscation and delayed execution
- Checks for debugging, virtual-machine, or analysis environments

These behaviors can expose sensitive information and may trigger antivirus/EDR detections. Do not use real accounts, passwords, or personal data during testing.

## Safe test procedure

1. Create a disposable Windows VM and take a snapshot.
2. Disconnect shared folders, clipboard sharing, and host credentials where practical.
3. Use only synthetic text such as `LAB_TEST_123`; do not sign in to personal accounts.
4. Record the VM snapshot name, Windows version, security-tool version, test time, and alert names.
5. Keep any test network traffic contained. Do not configure a live exfiltration destination for real user input.
6. After the test, run the cleanup script in `CLEANUP.md`, verify the startup entry is gone, and revert the VM snapshot.

## Persistence indicator

The reported per-user startup location is:

`HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run`

The reported value name is:

`WindowsUpdateHelper`

**Important:** The `Run` key can contain startup entries for legitimate applications. The cleanup script removes only the `WindowsUpdateHelper` value; it does not delete the entire `Run` key.

## Suggested repository files

- `README.md` — project scope and lab safety
- `CLEANUP.md` — manual and scripted cleanup steps
- `cleanup_windows.bat` — removes only the named startup value after confirmation

## Limitations

This documentation does not certify the code as safe. Review the source, isolate execution, and treat any sample that captures global keyboard input or sends data externally as potentially dangerous.
