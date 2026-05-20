# devcontainer-base

Minimal devcontainer template reusable across all projects.

## Stack

- **Base image**: Ubuntu 24.04
- **Version manager**: [mise](https://mise.jdx.dev/) — manages Python, Node, Ruby, Go and any other runtime
- **Shell**: bash with full autocompletion (including mise completion)
- **Utilities**: tmux, ripgrep, fd, jq, tree, htop, curl, wget, git, make

## Usage

### New project

1. Copy the `.devcontainer/` folder into the project root
2. Update `"name"` in `devcontainer.json`
3. Create a `mise.toml` in the project root with the required tools:

```toml
[tools]
python = "3.12"
# node = "22"
# go = "1.23"
```

4. Start the workspace:

```bash
devpod up . --ide none
```

### Project-specific setup

Anything project-specific belongs in `mise.toml` (tools and tasks) or a dedicated script — not in this template.

## Structure

```
.devcontainer/
├── Dockerfile              # base image with OS utilities and mise
├── devcontainer.json       # devcontainer configuration
└── scripts/
    └── setup.sh            # generic bootstrap: mise trust + install
```
