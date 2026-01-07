#!/usr/bin/env bash
set -e

VERSION=$(cat VERSION)
PREFIX="${PREFIX:-/usr/local}"
PLIST_DIR="$HOME/Library/LaunchAgents"
PLIST_NAME="com.maktools.claude-heartbeat.plist"

echo "Installing claude-heartbeat v${VERSION}..."

# Install binary
mkdir -p "$PREFIX/bin"
cp "bin/Claude Heartbeat Utility" "$PREFIX/bin/"
chmod 755 "$PREFIX/bin/Claude Heartbeat Utility"

# Install launchd plist
mkdir -p "$PLIST_DIR"
sed "s|INSTALL_PREFIX|$PREFIX|g" launchd/com.maktools.claude-heartbeat.plist.template > "$PLIST_DIR/$PLIST_NAME"

echo "✓ Installed to $PREFIX/bin/Claude Heartbeat Utility"
echo "✓ LaunchAgent installed to $PLIST_DIR/$PLIST_NAME"
echo ""
echo "To start the service:"
echo "  launchctl load $PLIST_DIR/$PLIST_NAME"
echo ""
echo "To stop the service:"
echo "  launchctl unload $PLIST_DIR/$PLIST_NAME"
echo ""
echo "View logs:"
echo "  tail -f /tmp/claude-heartbeat.log"
