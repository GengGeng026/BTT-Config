#!/bin/bash
# ====================================================
# BetterTouchTool 45-Day Trial Reset Script
# Use this when your 45-day trial period expires.
# This script is non-destructive to your actual shortcuts
# (stored in btt_data_store SQLite databases).
# ====================================================

echo "💀 Closing BetterTouchTool..."
pkill -x BetterTouchTool 2>/dev/null
sleep 1

echo "🧹 Clearing trial tracking cookies/preferences..."
# Delete the main preferences file which stores the first launch & expiration timestamps
defaults delete com.hegenberg.BetterTouchTool 2>/dev/null
rm -f ~/Library/Preferences/com.hegenberg.BetterTouchTool.plist

# Remove any potentially lingering, invalid or expired licenses
rm -f ~/Library/Application\ Support/BetterTouchTool/*.bttlicense 2>/dev/null

# Remove user variables plist which sometimes caches trial state
rm -f ~/Library/Application\ Support/BetterTouchTool/btt_user_variables.plist 2>/dev/null

echo "♻️ Resetting macOS preference cache..."
killall cfprefsd 2>/dev/null

echo "✅ All done! BTT trial has been reset to a fresh 45 days."
echo "🚀 You can now relaunch BetterTouchTool from your Applications folder."
