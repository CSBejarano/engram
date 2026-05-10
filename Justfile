# Engram - Memory for AI Agents

# Build and install
build:
    go install ./cmd/engram

# Run tests
test:
    go test ./...

# Lint
lint:
    go vet ./...

# Start server
serve:
    engram serve

# Setup
setup:
    engram setup

# === Pi Coding Agent ===

pi_ext := "~/GitHub/pi-vs-claude-code/extensions"

# g1

# 1. default pi
pi:
    pi

# 2. Pure focus pi: strip footer and status line entirely
ext-pure-focus:
    pi -e {{pi_ext}}/pure-focus.ts

# 3. Minimal pi: model name + 10-block context meter
ext-minimal:
    pi -e {{pi_ext}}/minimal.ts -e {{pi_ext}}/theme-cycler.ts

# 4. Cross-agent pi: load commands from .claude/, .gemini/, .codex/ dirs
ext-cross-agent:
    pi -e {{pi_ext}}/cross-agent.ts -e {{pi_ext}}/minimal.ts

# 5. Purpose gate pi: declare intent before working, persistent widget, focus the system prompt on the ONE PURPOSE for this agent
ext-purpose-gate:
    pi -e {{pi_ext}}/purpose-gate.ts -e {{pi_ext}}/minimal.ts

# 6. Customized footer pi: Tool counter, model, branch, cwd, cost, etc.
ext-tool-counter:
    pi -e {{pi_ext}}/tool-counter.ts

# 7. Tool counter widget: tool call counts in a below-editor widget
ext-tool-counter-widget:
    pi -e {{pi_ext}}/tool-counter-widget.ts -e {{pi_ext}}/minimal.ts

# 8. Subagent widget: /sub <task> with live streaming progress
ext-subagent-widget:
    pi -e {{pi_ext}}/subagent-widget.ts -e {{pi_ext}}/pure-focus.ts -e {{pi_ext}}/theme-cycler.ts

# 9. TillDone: task-driven discipline — define tasks before working
ext-tilldone:
    pi -e {{pi_ext}}/tilldone.ts -e {{pi_ext}}/theme-cycler.ts

#g2

# 10. Agent team: dispatcher orchestrator with team select and grid dashboard
ext-agent-team:
    pi -e {{pi_ext}}/agent-team.ts -e {{pi_ext}}/theme-cycler.ts

# 11. System select: /system to pick an agent persona as system prompt
ext-system-select:
    pi -e {{pi_ext}}/system-select.ts -e {{pi_ext}}/minimal.ts -e {{pi_ext}}/theme-cycler.ts

# 12. Launch with Damage-Control safety auditing
ext-damage-control:
    pi -e {{pi_ext}}/damage-control.ts -e {{pi_ext}}/minimal.ts -e {{pi_ext}}/theme-cycler.ts

# 13. Agent chain: sequential pipeline orchestrator
ext-agent-chain:
    pi -e {{pi_ext}}/agent-chain.ts -e {{pi_ext}}/theme-cycler.ts

#g3

# 14. Pi Pi: meta-agent that builds Pi agents with parallel expert research
ext-pi-pi:
    pi -e {{pi_ext}}/pi-pi.ts -e {{pi_ext}}/theme-cycler.ts

#ext

# 15. Session Replay: scrollable timeline overlay of session history (legit)
ext-session-replay:
    pi -e {{pi_ext}}/session-replay.ts -e {{pi_ext}}/minimal.ts

# 16. Theme cycler: Ctrl+X forward, Ctrl+Q backward, /theme picker
ext-theme-cycler:
    pi -e {{pi_ext}}/theme-cycler.ts -e {{pi_ext}}/minimal.ts

# === Aliases pi-* (consistentes con todos los proyectos) ===

# Pi con agent-team (dispatch multi-agente)
pi-team:
    pi -e {{pi_ext}}/agent-team.ts -e {{pi_ext}}/theme-cycler.ts

# Pi con agent-chain (pipelines secuenciales)
pi-chain:
    pi -e {{pi_ext}}/agent-chain.ts -e {{pi_ext}}/theme-cycler.ts

# Pi con system-select (cambiar entre agentes)
pi-system:
    pi -e {{pi_ext}}/system-select.ts -e {{pi_ext}}/minimal.ts -e {{pi_ext}}/theme-cycler.ts

# Pi con cross-agent (descubrir agentes .claude/ y .pi/)
pi-cross:
    pi -e {{pi_ext}}/cross-agent.ts -e {{pi_ext}}/minimal.ts

# Pi con damage-control (safety rules para bash)
pi-safe:
    pi -e {{pi_ext}}/damage-control.ts -e {{pi_ext}}/minimal.ts -e {{pi_ext}}/theme-cycler.ts

# Pi con subagent-widget (tareas en paralelo)
pi-sub:
    pi -e {{pi_ext}}/subagent-widget.ts -e {{pi_ext}}/pure-focus.ts -e {{pi_ext}}/theme-cycler.ts

# utils

# Open pi with one or more stacked extensions in a new terminal: just open minimal tool-counter
open +exts:
    #!/usr/bin/env bash
    args=""
    for ext in {{exts}}; do
        args="$args -e {{pi_ext}}/$ext.ts"
    done
    cmd="cd '{{justfile_directory()}}' && pi$args"
    escaped="${cmd//\\/\\\\}"
    escaped="${escaped//\"/\\\"}"
    osascript -e "tell application \"Terminal\" to do script \"$escaped\""

# Open every extension in its own terminal window
all:
    just open pure-focus
    just open minimal theme-cycler
    just open cross-agent minimal
    just open purpose-gate minimal
    just open tool-counter
    just open tool-counter-widget minimal
    just open subagent-widget pure-focus theme-cycler
    just open tilldone theme-cycler
    just open agent-team theme-cycler
    just open system-select minimal theme-cycler
    just open damage-control minimal theme-cycler
    just open agent-chain theme-cycler
    just open pi-pi theme-cycler
