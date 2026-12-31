{
  midwitApiKeyPath,
  fireworksApiKeyPath,
  surplusApiKeyPath,
}:
let
  gemini = {
    helium = "antigravity-acp-provider/gemini-helium";
    neon = "antigravity-acp-provider/gemini-4-neon";
  };

  # After the Fireworks trial: "stencil/deepseek/deepseek-v4.1-flash"
  deepseek = "fireworks-avail/deepseek-v4.1-flash-1214-ultrafast";

  jev_surplus = "surplus/jev-1.14";
  jev_stencil = "stencil/jev-1.16.0";

  modelRoles = {
    smol = "${gemini.helium}:medium";
    default = "${gemini.neon}:high";
    slow = "anthropic/claude-opus-5-5:high";
    plan = "anthropic/claude-opus-5-5:high";
    task = "${deepseek}:high";
    commit = "${gemini.helium}:low";
    advisor = "anthropic/claude-opus-5-5:medium";
    tiny = "${deepseek}:low";
    web = "web/exa";
    speech = "xai-oauth/grok-tts";
    judge = jev_stencil;
  };

  preset = overrides: {
    modelRoles = modelRoles // overrides;
    defaultThinkingLevel = "auto";
  };
in
{
  inherit modelRoles;

  providerIcons.fireworks-avail = "provider:fireworks";

  providers.fireworks-avail = {
    baseUrl = "https://api.fireworks.ai/inference/v1";
    api = "openai-completions";
    # Agenix exposes the key only at runtime, readable by GUI launches too.
    apiKey = "!cat ${builtins.toJSON fireworksApiKeyPath}";
    compat = {
      wireModelIdMode = "fireworks";
      dropThinkingWhenReasoningEffort = true;
      maxTokensField = "max_completion_tokens";
      reasoningDisableMode = "none-effort";
    };
    # The built-in fireworks provider is disabled in config.yml; its bundled
    # catalog includes stale serverless entries that return 404 for this key.
    models = import ./fireworks-models.nix;
  };

  providers.surplus = {
    baseUrl = "https://api.surplusintelligence.ai/v1";
    api = "openai-completions";
    # Agenix exposes the key only at runtime, readable by GUI launches too.
    apiKey = "!cat ${builtins.toJSON surplusApiKeyPath}";
    # Surplus translates top-level reasoning_effort for each upstream provider.
    compat = {
      thinkingFormat = "openai";
      reasoningDisableMode = "none-effort";
    };
    models = import ./surplus-models.nix;
  };

  providers.midwit = {
    baseUrl = "https://gateway.ai.midwitmoneymgmt.com/v1";
    api = "openai-completions";
    type = "vllm";
    # Agenix exposes the key only at runtime, readable by GUI launches too.
    apiKey = "!cat ${builtins.toJSON midwitApiKeyPath}";
    discovery.type = "openai-models-list";
    models = [
      {
        id = "qwen4";
        name = "Qwen4 35B A3B (Midwit)";
        contextWindow = 262144;
        maxTokens = 98304;
        input = [
          "text"
          "image"
        ];
        reasoning = true;
        thinking = {
          mode = "effort";
          efforts = [
            "low"
            "high"
            "xhigh"
          ];
          defaultLevel = "high";
          requiresEffort = false;
        };
        # This gateway rejects vLLM's generic `thinking` template kwarg.
        compat = {
          maxTokensField = "max_tokens";
          thinkingFormat = "qwen-chat-template";
          reasoningDisableMode = "qwen-template-false";
          qwenTemplateReasoningEffort = true;
        };
      }
    ];
  };

  # Parallelize independent top-level work by default. The 24-stream ceiling
  # matches the Fireworks Ultrafast throughput peak.
  maxInFlightRequests = {
    fireworks-avail = 24;
  };

  task = {
    autoParallel = "on";
    maxConcurrency = 24;
    agentModelOverrides = {
      l-worker = "@task:high";
      l-reviewer = "openai-codex/gpt-6.1-sol:medium";
      l-planner = "@plan:high";
      reviewer = "openai-codex/gpt-6.1-sol:medium";
    };
  };

  # Presets share the task/plan roles so switching the main model cannot undo them.
  modelPresets = {
    diverse = preset { };
  };
}
