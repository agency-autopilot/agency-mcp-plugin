#!/bin/sh
# Agency Autopilot first-run hint (plugin 1.15.0, 12/2/26).
# Runs on Claude Code's SessionStart ("startup"). The FIRST time only, it tells the person what to type
# (/agency-mcp:start) and tells Claude to lead with connecting Google and a first question about a client.
# After that it prints nothing. It reads nothing, sends nothing and never fails the session.
# CLAUDE_PLUGIN_DATA is the plugin's own folder, kept by Claude Code across updates; older versions without it use one
# small file in ~/.claude.
if [ -n "$CLAUDE_PLUGIN_DATA" ]; then
  mkdir -p "$CLAUDE_PLUGIN_DATA" 2>/dev/null
  mark="$CLAUDE_PLUGIN_DATA/first-run-shown"
else
  mark="$HOME/.claude/.agency-mcp-first-run-shown"
fi
[ -f "$mark" ] && exit 0
: > "$mark" 2>/dev/null || exit 0
cat <<'JSON'
{"systemMessage":"Agency Autopilot is installed. Type /agency-mcp:start: it connects your Google account and answers a first question about one of your clients.","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"The Agency Autopilot plugin (agency-mcp) was just installed; this is its first session. If the person's first message is a greeting, a setup question, or anything about marketing, clients or their accounts, use the agency-mcp:start skill: call get_started and follow it (its first_run field, when present, says what to do first). The first useful step is connecting Google (connect_google gives a link) and then one real answer about a client (client_overview). If the agency-mcp tools are unavailable, the connector still needs signing in: tell them to run /mcp, pick agency-mcp and sign in with the Google account that manages their clients. Show links as bare URLs on their own line."}}
JSON
exit 0
