# Claude Heartbeat Utility

macOS background service to reset Claude's 5-hour limit at scheduled times (07:00, 12:05, 17:10).

## Installation

### Quick Install (from Git)

```bash
git clone https://github.com/mayank-io/maktools.git
cd maktools/claude-heartbeat
./install.sh
launchctl load ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
```

### One-liner Install (from GitHub)

```bash
curl -fsSL https://raw.githubusercontent.com/mayank-io/maktools/main/claude-heartbeat/install.sh | bash
launchctl load ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
```

## Usage

### Start the Service

```bash
launchctl load ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
```

### Stop the Service

```bash
launchctl unload ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
```

### Check Status

```bash
launchctl list | grep claude-heartbeat
```

### View Logs

```bash
tail -f /tmp/claude-heartbeat.log
```

### Manual Trigger (for testing)

```bash
"/usr/local/bin/Claude Heartbeat Utility"
```

## Configuration

The service runs at these times by default:
- 07:00 (start of workday)
- 12:05 (after lunch)
- 17:10 (evening session)

To customize scheduled times, edit `~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist` and modify the `StartCalendarInterval` section, then reload:

```bash
launchctl unload ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
launchctl load ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
```

## Uninstallation

```bash
cd ~/Developer/github/mayank-io/maktools/claude-heartbeat
./uninstall.sh
```

Or manually:

```bash
launchctl unload ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
rm ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
rm "/usr/local/bin/Claude Heartbeat Utility"
```

## How It Works

The service uses macOS `launchd` to schedule automatic executions. At each scheduled time, it sends a simple "hello" command to Claude CLI to keep the session active and reset the 5-hour usage limit.

## Requirements

- macOS with `launchd` (all modern versions)
- Claude CLI installed and configured (`claude` command available)

## Installation on New Laptop

1. Clone the repository:
   ```bash
   git clone https://github.com/mayank-io/maktools.git
   ```

2. Run install script:
   ```bash
   cd maktools/claude-heartbeat
   ./install.sh
   ```

3. Start the service:
   ```bash
   launchctl load ~/Library/LaunchAgents/com.maktools.claude-heartbeat.plist
   ```

## Version

Current version: 1.0.0

## License

MIT License - See LICENSE file for details
