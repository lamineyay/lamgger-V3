# Cleanup and Recovery

## Before cleanup

- Use this only on the Windows account and VM where you performed the authorized test.
- Save any required defensive logs first.
- Close the test program normally if possible.
- Do not delete the whole `HKCU\Software\Microsoft\Windows\CurrentVersion\Run` key: other applications may rely on entries stored there.

## Run the cleanup script

1. Save `cleanup_windows.bat`.
2. Double-click it from the same Windows account used for the lab.
3. Read the displayed target and confirm only if it matches your test.
4. Reboot or sign out/in if you need to verify that the startup entry no longer runs.

The script removes only this value:

- Key: `HKCU\Software\Microsoft\Windows\CurrentVersion\Run`
- Value: `WindowsUpdateHelper`

It does not delete the registry key itself, terminate unrelated processes, or remove files.

## Verify manually

Open Command Prompt and run:

```bat
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdateHelper"
```

If the value is absent, Windows will report that the specified registry value cannot be found.

If you need to remove a test executable or output files, identify the exact paths from your own lab notes and remove them manually after confirming they are test artifacts. Avoid broad deletion commands.
