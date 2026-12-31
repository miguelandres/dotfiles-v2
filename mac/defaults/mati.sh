#!/usr/bin/env bash

# ~/.macos — https://mths.be/macos

SCRIPT=$(readlink -f $0)

read -t 10 -p "Run ${SCRIPT} ? This may screw up your System Settings app until restart. Skipping in 10 secs [y/n] " yn
if [[ $? -gt 128 ]]; then
  echo "Timed out. Skipping this script."
  exit
else
  case $yn in
    [Yy]*) ;;
    [Nn]*)
      echo "Not running the script"
      exit
      ;;
    *)
      echo "Not running the script"
      exit
      ;;
  esac
fi
echo "Running ${SCRIPT}"

# Close any open System Preferences panes, to prevent them from overriding
# settings we’re about to change
osascript -e 'tell application "System Settings" to quit'

# Ask for the administrator password upfront
sudo -v

# Keep-alive: update existing `sudo` time stamp until `.macos` has finished
while true; do
  sudo -n true
  sleep 60
  kill -0 "$$" || exit
done 2> /dev/null &

# Disable “natural” (Lion-style) scrolling
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# Use list view in all Finder windows by default
# Four-letter codes for view modes: Icon `icnv`, Column `clmv`, Gallery `glyv`, List "Nlsv"
defaults write com.apple.finder FXPreferredViewStyle -string "clmv"

###############################################################################
# Dock                                                                        #
###############################################################################

# Uncomment when https://github.com/kcrawford/dockutil/issues/146 is fixed

dockutil --remove all --no-restart
dockutil --add "/Applications/Forklift.app" --no-restart
dockutil --add "/Applications/Google Chrome.app" --no-restart
dockutil --add "/Applications/Dashlane.app" --no-restart
dockutil --add "/Applications/WhatsApp.app" --no-restart
dockutil --add "/System/Applications/Messages.app" --no-restart
dockutil --add "/System/Applications/Mail.app" --no-restart
dockutil --add "/System/Applications/Facetime.app" --no-restart
dockutil --add "/System/Applications/Calendar.app" --no-restart
dockutil --add "/System/Applications/Contacts.app" --no-restart
dockutil --add "/Applications/Ghostty.app" --no-restart
dockutil --add "/System/Applications/Music.app" --no-restart
dockutil --add "/System/Applications/App Store.app" --no-restart
dockutil --add "/System/Applications/System Settings.app" --no-restart
dockutil --add "/System/Applications/Utilities/Activity Monitor.app" --no-restart
dockutil --add "/Applications/Adobe Photoshop 2026/Adobe Photoshop 2026.app" --no-restart
dockutil --add "/Applications/Adobe Lightroom CC/Adobe Lightroom.app" --no-restart
dockutil --add "/System/Applications/Home.app" --no-restart
dockutil --add "/Applications/Gemini.app" --no-restart

killall Dock

###############################################################################
# Kill affected applications                                                  #
###############################################################################

for app in "Activity Monitor" \
  "Address Book" \
  "Calendar" \
  "cfprefsd" \
  "Contacts" \
  "Dock" \
  "Finder" \
  "Mail" \
  "Messages" \
  "Safari" \
  "SystemUIServer"; do
  killall "${app}" &> /dev/null
done
echo "Done. Note that some of these changes require a logout/restart to take effect."
