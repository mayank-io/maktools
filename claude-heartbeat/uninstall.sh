#!/usr/bin/env bash
set -e

PREFIX="${PREFIX:-/usr/local}"
PLIST_DIR="$HOME/Library/LaunchAgents"
PLIST_NAME="com.maktools.claude-heartbeat.plist"

echo "Uninstalling claude-heartbeat..."

# Stop and unload service if running
if launchctl list | grep -q "com.maktools.claude-heartbeat"; then
    echo "Stopping service..."
    launchctl unload "$PLIST_DIR/$PLIST_NAME" 2>/dev/null || true
fi

# Remove files
rm -f "$PREFIX/bin/Claude Heartbeat Utility"
rm -f "$PLIST_DIR/$PLIST_NAME"

echo "✓ Removed $PREFIX/bin/Claude Heartbeat Utility"
echo "✓ Removed $PLIST_DIR/$PLIST_NAME"
echo ""
echo "Logs remain at /tmp/claude-heartbeat.log (delete manually if desired)"
