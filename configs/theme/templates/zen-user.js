// {{name}} theme for Zen (colours from palette.conf).
// user.js re-applies these on every start. Delete this file to stop enforcing them.

// Load chrome/userChrome.css and chrome/userContent.css
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Zen accent = Violet (was: follow system AccentColor)
user_pref("zen.theme.accent-color", "{{violet}}");
