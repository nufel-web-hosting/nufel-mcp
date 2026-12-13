#!/usr/bin/env sh
# Connect Claude Code to Nufel. Replace nfk_... with your own key (Min side -> AI agent -> Create a key).
# Never commit a real key.
claude mcp add --transport http nufel https://mcp.nufel.no --header "Authorization: Bearer nfk_..."
