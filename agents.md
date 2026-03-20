# Sprites Agent Commands

This document explains how to use the Sprites CLI commands available in the justfile for managing sandbox environments.

## What are Sprites?

Sprites are persistent, hardware-isolated execution environments for arbitrary code. They provide:
- **Persistence** - Filesystem state is preserved between sessions
- **Automatic Idle Behavior** - Sprites go idle when not in use (no compute charges)
- **HTTP Access** - Each sprite gets a unique URL for web services
- **Security** - Hardware-isolated environments for safe code execution

## Authentication Commands

### `just login`
Authenticate with Fly.io to access Sprites services.

### `just logout`
Remove Sprites configuration from your system.

### `just org-auth`
Add an API token for organization access.

### `just org-list`
Show configured organization tokens.

### `just org-logout`
Remove all organization tokens.

### `just org-keyring-enable/disable`
Enable or disable keyring usage for storing tokens.

## Sprite Management

### `just create [name]`
Create a new sprite with the specified name.
```bash
just create my-sprite
just create development-sprite
```

### `just use [name]`
Activate a sprite for the current directory (creates `.sprite` file).
```bash
just use my-sprite
```

### `just list` or `just ls`
List all sprites in your organization.

### `just destroy [name]`
Permanently delete a sprite.
```bash
just destroy my-sprite
```

## Command Execution

### `just exec [command]`
Execute a command in the sandbox sprite environment.
```bash
just exec ls -la
just exec npm install
just exec python script.py
```

### `just x [command]`
Alias for `just exec` - execute a command in the sandbox.

### `just console` or `just c`
Open an interactive shell in the sprite environment.
- Use `Ctrl+\` to detach and leave session running
- Supports bash, zsh, fish, tcsh, ksh

## Checkpoints

Checkpoints allow you to save and restore filesystem state.

### `just checkpoint-create [comment]`
Create a new checkpoint with optional description.
```bash
just checkpoint-create "Before major changes"
```

### `just checkpoint-list` or `just checkpoint-ls`
List all available checkpoints.

### `just checkpoint-info [version]`
Show detailed information about a specific checkpoint.
```bash
just checkpoint-info v2
```

### `just checkpoint-delete [version]` or `just checkpoint-rm [version]`
Delete a specific checkpoint.
```bash
just checkpoint-delete v3
```

### `just restore [version]`
Restore sprite to a previous checkpoint version.
```bash
just restore v1
```

## Networking

### `just proxy [ports]`
Forward local ports to the sprite environment.
```bash
just proxy 8080                    # Forward local 8080 to remote 8080
just proxy 3000 8080               # Forward multiple ports
just proxy 4005:4000              # Forward local 4005 to remote 4000
just proxy 3001:3000 8081:8080     # Forward multiple port mappings
```

### `just url`
Show the sprite's HTTP URL and current authentication settings.

### `just url-update [auth]`
Update URL authentication settings.
```bash
just url-update public     # Make URL publicly accessible
just url-update sprite     # Require org membership (default)
```

## Utility Commands

### `just api [path]`
Make authenticated API calls to the Sprites API.
```bash
just api /exec -X GET
just api /checkpoints
```

### `just upgrade`
Upgrade the sprite CLI client to the latest version.

## Common Workflows

### Development Environment Setup
```bash
# Create and activate a new sprite
just create dev-environment
just use dev-environment

# Install dependencies and start development
just console  # Opens interactive shell
npm install
npm start
```

### Safe Experimentation
```bash
# Create checkpoint before making changes
just checkpoint-create "Before risky changes"

# Make your changes...
just exec rm -rf /some/directory

# If something goes wrong, restore
just restore v1  # Restore to previous checkpoint
```

### Web Service Deployment
```bash
# Forward ports for local development
just proxy 3000 8080

# Make service publicly accessible
just url-update public

# Get the public URL
just url
```

### Background Processes
```bash
# Start a long-running process
just exec npm start

# Detach with Ctrl+\\ to leave it running

# Reattach later
just console
```

## Security Notes

- **Public URLs** are accessible to anyone on the internet
- Never expose secrets, environment variables, or sensitive data via HTTP
- Use `public` authentication only for demos, webhooks, or truly public services
-Sprites provide hardware isolation, but follow security best practices

## Configuration

The justfile is configured to use the "sandbox" sprite by default for most commands. You can override this by:
1. Using `just use [sprite-name]` to set a different default
2. Modifying the `-s sandbox` flags in the justfile
3. Using the `-o` flag to specify organizations

## Getting Help

For more detailed information:
- Visit https://docs.sprites.dev/ for full documentation
- Use `sprite --help` for command-specific help
- Check the Sprites API documentation for programmatic access
