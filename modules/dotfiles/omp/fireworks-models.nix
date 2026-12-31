[
  {
    id = "deepseek-v4.1-flash";
    name = "DeepSeek V4.1 Flash (avail)";
    contextWindow = 1048576;
    maxTokens = 384000;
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
    };
    cost = {
      input = 0.3;
      output = 1.2;
      cacheRead = 0.006;
      cacheWrite = 0.0;
    };
  }
  {
    id = "deepseek-v4.1-flash-1017";
    name = "DeepSeek V4.1 Flash 1017 (avail)";
    contextWindow = 1048576;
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
    };
    cost = {
      input = 0.3;
      output = 1.2;
      cacheRead = 0.006;
      cacheWrite = 0.0;
    };
  }
  {
    id = "deepseek-v4.1-flash-1214";
    name = "DeepSeek V4.1 Flash 1214 (avail)";
    contextWindow = 1048576;
    maxTokens = 384000;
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
    };
    cost = {
      input = 0.15;
      output = 0.6;
      cacheRead = 0.003;
      cacheWrite = 0.0;
    };
  }
  {
    id = "deepseek-v4.1-flash-1214-ultrafast";
    name = "DeepSeek V4.1 Flash 1214 Ultrafast (avail)";
    contextWindow = 1048576;
    maxTokens = 384000;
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
    };
    cost = {
      input = 0.15;
      output = 0.6;
      cacheRead = 0.003;
      cacheWrite = 0.0;
    };
    compat = {
      wireModelIdMode = "firepass";
    };
  }
  {
    id = "ember-1";
    name = "Ember-1 (avail)";
    contextWindow = 1048576;
    input = [
      "text"
      "image"
    ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 3.0;
      output = 15.0;
      cacheRead = 0.3;
      cacheWrite = 0.0;
    };
  }
  {
    id = "glm-5.3";
    name = "GLM-5.3 (avail)";
    contextWindow = 1048576;
    maxTokens = 131072;
    input = [ "text" ];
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
    cost = {
      input = 1.4;
      output = 4.4;
      cacheRead = 0.26;
      cacheWrite = 0.0;
    };
  }
  {
    id = "glm-5.3-flash";
    name = "GLM 5.3 Flash (avail)";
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
    cost = {
      input = 0.15;
      output = 0.5;
      cacheRead = 0.03;
      cacheWrite = 0.0;
    };
  }
  {
    id = "hy4-flash";
    name = "Hy4 flash (avail)";
    contextWindow = 524288;
    maxTokens = 65536;
    input = [
      "text"
      "image"
    ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 0.07;
      output = 0.281;
      cacheRead = 0.003;
      cacheWrite = 0.0;
    };
  }
  {
    id = "inkling-2-mini";
    name = "Inkling 2 Mini (avail)";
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
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 0.15;
      output = 0.5;
      cacheRead = 0.015;
      cacheWrite = 0.0;
    };
  }
  {
    id = "inkling-2-small";
    name = "Inkling 2 Small (avail)";
    contextWindow = 1048576;
    maxTokens = 262144;
    input = [
      "text"
      "image"
    ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 0.3;
      output = 1.0;
      cacheRead = 0.03;
      cacheWrite = 0.0;
    };
  }
  {
    id = "kimi-k3";
    name = "Kimi K3 (avail)";
    contextWindow = 1048576;
    maxTokens = 1048576;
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
      effortMap = {
        max = "max";
      };
    };
    cost = {
      input = 3.0;
      output = 15.0;
      cacheRead = 0.3;
      cacheWrite = 0.0;
    };
  }
  {
    id = "kimi-k3.1-pro";
    name = "Kimi K3.1 Pro (avail)";
    contextWindow = 1048576;
    maxTokens = 1048576;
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
      effortMap = {
        max = "max";
      };
    };
    cost = {
      input = 2.0;
      output = 10.0;
      cacheRead = 0.2;
      cacheWrite = 0.0;
    };
  }
  {
    id = "minimax-m3";
    name = "MiniMax M3 (avail)";
    contextWindow = 512000;
    maxTokens = 131072;
    input = [ "text" ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 0.3;
      output = 1.2;
      cacheRead = 0.06;
      cacheWrite = 0.0;
    };
    compat = {
      supportsReasoningEffort = false;
    };
  }
  {
    id = "minimax-m3.1-flash";
    name = "MiniMax M3.1 Flash (avail)";
    contextWindow = 1048576;
    maxTokens = 524288;
    input = [
      "text"
      "image"
    ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 0.15;
      output = 0.6;
      cacheRead = 0.015;
      cacheWrite = 0.0;
    };
  }
  {
    id = "minimax-m4";
    name = "MiniMax M4 (avail)";
    contextWindow = 1048576;
    maxTokens = 262144;
    input = [
      "text"
      "image"
    ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      requiresEffort = true;
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 0.8;
      output = 3.1;
      cacheRead = 0.05;
      cacheWrite = 0.0;
    };
  }
  {
    id = "muse-spark-open";
    name = "Muse Spark Open (avail)";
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
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 1.25;
      output = 4.25;
      cacheRead = 0.15;
      cacheWrite = 0.0;
    };
  }
  {
    id = "nemotron-3-ultra-nvfp4";
    name = "NVIDIA Nemotron 3 Ultra NVFP4 (avail)";
    contextWindow = 262144;
    maxTokens = 128000;
    input = [ "text" ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 0.6;
      output = 2.4;
      cacheRead = 0.12;
      cacheWrite = 0.0;
    };
  }
  {
    id = "nemotron-lightning-3.5-30b-a3b";
    name = "Nemotron Lightning 3.5 30B A3B (avail)";
    contextWindow = 262144;
    input = [ "text" ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 0.05;
      output = 0.2;
      cacheRead = 0.01;
      cacheWrite = 0.0;
    };
  }
  {
    id = "qwen3.8-2.4t-a95b";
    name = "Qwen3.8-2.4T-A95B (avail)";
    contextWindow = 262144;
    maxTokens = 262144;
    input = [ "text" ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 2.0;
      output = 6.0;
      cacheRead = 0.25;
      cacheWrite = 0.0;
    };
  }
  {
    id = "qwen3.8-max";
    name = "Qwen 3.8 Max (avail)";
    contextWindow = 1000000;
    maxTokens = 131072;
    input = [
      "text"
      "image"
    ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 2.0;
      output = 6.0;
      cacheRead = 0.25;
      cacheWrite = 0.0;
    };
  }
  {
    id = "qwen4-max";
    name = "Qwen4 Max (avail)";
    contextWindow = 262144;
    maxTokens = 262144;
    input = [
      "text"
      "image"
    ];
    reasoning = true;
    thinking = {
      mode = "effort";
      efforts = [
        "minimal"
        "low"
        "medium"
        "high"
        "xhigh"
      ];
      defaultLevel = "high";
      effortMap = {
        minimal = "none";
      };
    };
    cost = {
      input = 1.5;
      output = 4.5;
      cacheRead = 0.075;
      cacheWrite = 0.0;
    };
  }
]
