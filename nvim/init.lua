vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.softtabstop = -1

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.scrolloff = 1
vim.o.sidescrolloff = 2

vim.o.breakindent = true
vim.o.linebreak = true

vim.o.list = true
vim.o.listchars = "tab:» ,trail:⣿,extends:…,precedes:…,nbsp:␣"

vim.o.cedit = "^X"
vim.o.wildignorecase = true

vim.o.autocomplete = true
vim.o.complete = ".,w,b,t,o"
vim.o.completeopt = "menuone,popup,fuzzy,noselect"

vim.o.pumblend = 10
vim.o.pumborder = "rounded"
vim.o.pumheight = 10
vim.o.winblend = 10
vim.o.winborder = "rounded"

vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })

vim.keymap.set({ "n", "x", "o" }, "n", "'Nn'[v:searchforward]", { expr = true })
vim.keymap.set({ "n", "x", "o" }, "N", "'nN'[v:searchforward]", { expr = true })

vim.keymap.set("x", "g/", "<Esc>/\\%V")

vim.keymap.set("n", "<M-]>", "gt")
vim.keymap.set("n", "<M-[>", "gT")

-- Go to previous window.
local function switch_to_alt_win()
  local currwin = vim.fn.winnr()
  vim.cmd("wincmd p")

  if vim.fn.winnr() == currwin then
    vim.cmd("wincmd w")
  end
end

vim.keymap.set("n", "<Tab>", function()
  if vim.v.count == 0 then
    switch_to_alt_win()
  else
    vim.cmd(vim.v.count .. "wincmd w")
  end
end, { desc = "Go to previous or [count] window" })

vim.keymap.set("n", "<S-Tab>", "<C-^>")

vim.keymap.set({ "n", "i", "x" }, "<M-h>", [[<C-\><C-N><C-W>h]])
vim.keymap.set({ "n", "i", "x" }, "<M-j>", [[<C-\><C-N><C-W>j]])
vim.keymap.set({ "n", "i", "x" }, "<M-k>", [[<C-\><C-N><C-W>k]])
vim.keymap.set({ "n", "i", "x" }, "<M-l>", [[<C-\><C-N><C-W>l]])

vim.keymap.set("n", "<C-Up>", '"<Cmd>resize +" . v:count1 . "<CR>"', { expr = true, replace_keycodes = false })
vim.keymap.set("n", "<C-Down>", '"<Cmd>resize -" . v:count1 . "<CR>"', { expr = true, replace_keycodes = false })
vim.keymap.set("n", "<C-Left>", '"<Cmd>vert resize -" . v:count1 . "<CR>"', { expr = true, replace_keycodes = false })
vim.keymap.set("n", "<C-Right>", '"<Cmd>vert resize +" . v:count1 . "<CR>"', { expr = true, replace_keycodes = false })

vim.keymap.set("x", "Y", '"+y')
vim.keymap.set("x", "D", '"+d')

vim.keymap.set("c", "<C-A>", "<Home>")
vim.keymap.set("c", "<C-B>", "<Left>")
vim.keymap.set("c", "<C-F>", "<Right>")
vim.keymap.set("c", "<M-b>", "<S-Left>")
vim.keymap.set("c", "<M-f>", "<S-Right>")

vim.keymap.set("n", "yoc", "<Cmd>setlocal cursorline! cursorline?<CR>")
vim.keymap.set("n", "yol", "<Cmd>setlocal list! list?<CR>")
vim.keymap.set("n", "yon", "<Cmd>setlocal number! number?<CR>")
vim.keymap.set("n", "yor", "<Cmd>setlocal relativenumber! relativenumber?<CR>")
vim.keymap.set("n", "yow", "<Cmd>setlocal wrap! wrap?<CR>")

local augroup = vim.api.nvim_create_augroup("my.nvim", {})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  desc = "Restore last cursor position",
  callback = function(ev)
    local exclude = { "gitcommit", "gitrebase" }
    if vim.tbl_contains(exclude, vim.bo[ev.buf].filetype) or vim.wo.diff then
      return
    end

    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    local lcount = vim.api.nvim_buf_line_count(ev.buf)
    if mark[1] > 0 and mark[1] <= lcount then
      vim.cmd('normal! g`"')
    end
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  desc = "Highlight the yanked text",
  callback = function()
    vim.hl.on_yank({ higroup = "Visual", timeout = 300 })
  end,
})

vim.pack.add({
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/kylechui/nvim-surround",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/mfussenegger/nvim-lint",
  "https://github.com/miikanissi/modus-themes.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/tpope/vim-eunuch",
  "https://github.com/tpope/vim-fugitive",
})

require("fzf-lua").setup({ fzf_colors = true })

vim.keymap.set("n", "<M-/>", function()
  if vim.v.count == 0 then
    vim.cmd("FzfLua files")
  else
    vim.cmd("FzfLua live_grep")
  end
end, { desc = "FzfLua [files/live_grep]" })

local gitsigns = require("gitsigns")

gitsigns.setup({
  current_line_blame = true,
  signs_staged_enable = false,

  on_attach = function(bufnr)
    ---@param lhs string
    ---@param rhs string|function
    ---@param desc string
    local function nnoremap(lhs, rhs, desc)
      local opts = { buffer = bufnr, desc = desc }
      vim.keymap.set("n", lhs, rhs, opts)

      -- Create some uppercase aliases.
      if not lhs:match("%W") then
        opts.remap = true
        vim.keymap.set("n", lhs:upper(), lhs, opts)
      end
    end

    nnoremap("]c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
      else
        gitsigns.nav_hunk("next")
      end
    end, "Jump to next hunk")

    nnoremap("[c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
      else
        gitsigns.nav_hunk("prev")
      end
    end, "Jump to previous hunk")

    nnoremap("Ub", function()
      gitsigns.blame_line({ full = true })
    end, "Run current line blame")

    nnoremap("Up", gitsigns.preview_hunk_inline, "Preview hunk near cursor")
    nnoremap("Ur", gitsigns.reset_hunk, "Reset hunk near cursor")
    nnoremap("Us", gitsigns.stage_hunk, "Stage hunk near cursor")
  end,
})

local lint = require("lint")

lint.linters_by_ft = {
  c = { "clang-tidy" },
  cpp = { "clang-tidy" },
  markdown = { "markdownlint-cli2" },
  python = { "ruff" },
  sh = { "shellcheck" },
}

vim.api.nvim_create_autocmd("BufWritePost", {
  group = augroup,
  desc = "Run linters by file type",
  callback = function()
    lint.try_lint(nil, { ignore_errors = true })
  end,
})

vim.keymap.set("n", "gK", function()
  vim.diagnostic.open_float()
end, { desc = "Show diagnostics near cursor" })

vim.keymap.set("n", "grq", function()
  vim.diagnostic.setqflist()
end, { desc = "vim.diagnostic.setqflist()" })

vim.cmd("colorscheme modus")

vim.lsp.enable({
  "clangd",
  "emmylua_ls",
  "jdtls",
  "pyright",
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup,
  desc = "Enable various LSP features",
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

    if client:supports_method("textDocument/inlayHint") then
      vim.keymap.set("n", "<BS>", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
      end, { buffer = ev.buf, desc = "Toggle inlay hints" })
    end

    if client:supports_method("textDocument/definition") then
      vim.keymap.set("n", "gd", "<Cmd>FzfLua lsp_definitions<CR>", { buffer = ev.buf })
    end

    if client:supports_method("textDocument/documentSymbol") then
      vim.keymap.set("n", "gO", "<Cmd>FzfLua lsp_document_symbols<CR>", { buffer = ev.buf })
    end

    if client:supports_method("workspace/symbol") then
      vim.keymap.set("n", "gr/", "<Cmd>FzfLua lsp_workspace_symbols<CR>", { buffer = ev.buf })
    end
  end,
})

require("conform").setup({
  formatters_by_ft = {
    c = { "clang-format" },
    cpp = { "clang-format" },
    json = { "prettier" },
    lua = { "stylua" },
    markdown = { "prettier" },
    python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
    sh = { "shfmt" },
  },
  default_format_opts = { lsp_format = "fallback" },
})

vim.g.markdown_recommended_style = 0
vim.o.formatexpr = "v:lua.require('conform').formatexpr()"
