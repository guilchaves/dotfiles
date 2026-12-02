function kimi-code
    env \
    ANTHROPIC_API_KEY="$KIMI_API_KEY" \
    ANTHROPIC_BASE_URL="https://api.kimi.com/coding/" \
    ANTHROPIC_MODEL="kimi-k2.6" \
    ANTHROPIC_DEFAULT_OPUS_MODEL="kimi-k2.6" \
    ANTHROPIC_DEFAULT_SONNET_MODEL="kimi-k2.6" \
    ANTHROPIC_DEFAULT_HAIKU_MODEL="kimi-k2.6" \
    CLAUDE_CODE_SUBAGENT_MODEL="kimi-k2.6" \
    ENABLE_TOOL_SEARCH=false \
    claude
end
