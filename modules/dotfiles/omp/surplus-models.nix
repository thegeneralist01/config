[
  {
    id = "glm-5.3";
    name = "GLM 5.3 (Surplus)";
    contextWindow = 1000000;
    maxTokens = 131072;
    input = [
      "text"
    ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "low"
        "high"
        "max"
      ];
      defaultLevel = "max";
      requiresEffort = true;
    };
  }
  {
    id = "glm-5.3-flash";
    name = "GLM 5.3 Flash (Surplus)";
    contextWindow = 1048576;
    maxTokens = 131072;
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
        "max"
      ];
      defaultLevel = "max";
      requiresEffort = true;
    };
  }
  {
    id = "deepseek-v4.1-flash-1214";
    name = "DeepSeek V4.1 Flash 1214 (Surplus)";
    contextWindow = 1048576;
    maxTokens = 393216;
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
        "max"
      ];
      defaultLevel = "high";
      requiresEffort = false;
    };
  }
  {
    id = "jev-1.14";
    name = "JEV 1.14 (Surplus)";
    api = "openrouter-decisions";
    kind = "judge";
    contextWindow = 65536;
    input = [
      "text"
    ];
  }
]
