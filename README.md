# daily-compliments Plugin

A Claude Code plugin that gives you a compliment every day and logs the date/time on every prompt submission.

## Plugin Structure

```
claudehook/
├── .claude-plugin/
│   └── plugin.json          # Plugin manifest (name, description, version, author)
├── hooks/
│   └── hooks.json           # Hook definitions (UserPromptSubmit)
├── scripts/
│   └── show-date.sh         # Hook script that logs and displays date/time
├── skills/
│   └── compliment/
│       └── SKILL.md         # Compliment skill definition
└── README.md
```

## Installation Steps

### Step 1: Author the Plugin

Create the plugin source with the structure above. The key files are:

- `.claude-plugin/plugin.json` - Plugin manifest:
  ```json
  {
    "name": "daily-compliments",
    "description": "A plugin that gives you a compliment every day and tells you today's date",
    "version": "1.0.0",
    "author": {
      "name": "kvenkatrajan"
    }
  }
  ```
  > **Note:** Do NOT add `"hooks": "./hooks/hooks.json"` to `plugin.json`. The `hooks/hooks.json` file at the plugin root is auto-loaded by Claude Code. Referencing it explicitly causes a "Duplicate hooks file detected" error.

- `hooks/hooks.json` - Hook definitions:
  ```json
  {
    "hooks": {
      "UserPromptSubmit": [
        {
          "hooks": [
            {
              "type": "command",
              "command": "bash ${CLAUDE_PLUGIN_ROOT}/scripts/show-date.sh"
            }
          ]
        }
      ]
    }
  }
  ```

- `skills/compliment/SKILL.md` - Skill definition with frontmatter:
  ```markdown
  ---
  description: Give the user a unique, heartfelt compliment to brighten their day
  user_invocable: true
  ---
  (skill prompt here)
  ```

### Step 2: Register a Local Marketplace

Add an entry to `~/.claude/plugins/known_marketplaces.json`:

```json
{
  "local-plugins": {
    "source": {
      "source": "directory",
      "path": "C:\\Users\\<username>\\.claude\\plugins\\marketplaces\\local-plugins"
    },
    "installLocation": "C:\\Users\\<username>\\.claude\\plugins\\marketplaces\\local-plugins",
    "lastUpdated": "2026-03-17T00:00:00.000Z"
  }
}
```

### Step 3: Create the Marketplace Config

Create `~/.claude/plugins/marketplaces/local-plugins/.claude-plugin/marketplace.json`:

```json
{
  "name": "local-plugins",
  "version": "1.0.0",
  "description": "Local plugins",
  "owner": {
    "name": "kvenkatrajan"
  },
  "plugins": [
    {
      "name": "daily-compliments",
      "description": "A plugin that gives you a compliment every day and tells you today's date",
      "source": "./plugins/daily-compliments",
      "category": "productivity"
    }
  ]
}
```

### Step 4: Copy Plugin Files to Marketplace

Copy the plugin source files to:
```
~/.claude/plugins/marketplaces/local-plugins/plugins/daily-compliments/
```

### Step 5: Register the Plugin as Installed

Add an entry to `~/.claude/plugins/installed_plugins.json`:

```json
{
  "daily-compliments@local-plugins": [
    {
      "scope": "user",
      "installPath": "C:\\Users\\<username>\\.claude\\plugins\\marketplaces\\local-plugins\\plugins\\daily-compliments",
      "version": "1.0.0",
      "installedAt": "2026-03-17T00:00:00.000Z",
      "lastUpdated": "2026-03-17T00:00:00.000Z"
    }
  ]
}
```

### Step 6: Cache

Claude Code caches the plugin at:
```
~/.claude/plugins/cache/local-plugins/daily-compliments/1.0.0/
```
This is the copy that actually gets loaded at runtime. Any changes must be reflected here to take effect immediately.

### Step 7: Reload and Verify

Run `/reload-plugins` in Claude Code. Verify with `/doctor` that there are no errors.

## Gotcha: Duplicate Hooks Error

If `plugin.json` contains `"hooks": "./hooks/hooks.json"`, Claude Code will report:

> Duplicate hooks file detected: ./hooks/hooks.json resolves to already-loaded file

This is because `hooks/hooks.json` at the plugin root is loaded automatically. The `"hooks"` field in `plugin.json` should only reference **additional** hook files, not the standard one.
