return {
  "HiPhish/rainbow-delimiters.nvim",
  -- 只有在打开代码文件时才加载，提高启动速度
  event = "BufReadPost",
  opts = {
    strategy = {
      [""] = "rainbow-delimiters.strategy.global",
      vim = "rainbow-delimiters.strategy.local",
    },
    query = {
      [""] = "rainbow-delimiters",
      lua = "rainbow-blocks",
    },
    priority = {
      [""] = 110,
      lua = 210,
    },
    highlight = {
      "RainbowDelimiterRed",
      "RainbowDelimiterYellow",
      "RainbowDelimiterBlue",
      "RainbowDelimiterOrange",
      "RainbowDelimiterGreen",
      "RainbowDelimiterViolet",
      "RainbowDelimiterCyan",
    },
  },
  config = function(_, opts)
    -- 将配置应用到全局变量，这是该插件要求的特定方式
    vim.g.rainbow_delimiters = opts
  end,
}
