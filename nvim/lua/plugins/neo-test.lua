return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "antoinemadec/FixCursorHold.nvim",
    "marilari88/neotest-vitest",
'thenbe/neotest-playwright',

  },
  opts = {
	  adapters = {
		["neotest-vitest"] = {},
		["neotest-playwright"] = {opts = {
		persist_project_selection = true,
		enable_dynamic_test_discovery = true,
	}}
	  }
  }
}
