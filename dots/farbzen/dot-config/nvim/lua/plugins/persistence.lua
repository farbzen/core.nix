return {
  "persistence.nvim",
  after = function()
    local p = require("persistence")

    p.setup({
      dir = vim.fn.stdpath("state") .. "/sessions/",
      need = 1,
      branch = true,
    })
    local function shows_file(win)
      local buf = vim.api.nvim_win_get_buf(win)
      return vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= ""
    end

    vim.api.nvim_create_autocmd("User", {
      pattern = "PersistenceSavePre",
      callback = function()
        if not shows_file(vim.api.nvim_get_current_win()) then
          for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
            if shows_file(win) then
              vim.api.nvim_set_current_win(win)
              break
            end
          end
        end
        vim.cmd("silent! only")
      end,
    })

    vim.keymap.set("n", "<leader>ql", p.load, { desc = "Load the last session" })
    vim.keymap.set("n", "<leader>qL", p.select, { desc = "Select a session to load" })
    vim.keymap.set("n", "<leader>qd", p.stop, { desc = "Disable persistence (no save on exit)" })
  end,
}
