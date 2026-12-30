return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    -- Viền cho cửa sổ báo lỗi (Diagnostic Float)
    opts.diagnostics = opts.diagnostics or {}
    opts.diagnostics.float = { border = "rounded" }

    -- Viền cho các cửa sổ floating chuẩn của lspconfig
    require("lspconfig.ui.windows").default_options.border = "rounded"

    -- Ghi đè handler xem tài liệu (Hover - K) không dùng API deprecated
    local orig_hover = vim.lsp.handlers["textDocument/hover"]
    vim.lsp.handlers["textDocument/hover"] = function(err, result, ctx, config)
      config = config or {}
      config.border = "rounded"
      return orig_hover(err, result, ctx, config)
    end

    -- Ghi đè handler xem tham số hàm (Signature Help) không dùng API deprecated
    local orig_sig = vim.lsp.handlers["textDocument/signatureHelp"]
    vim.lsp.handlers["textDocument/signatureHelp"] = function(err, result, ctx, config)
      config = config or {}
      config.border = "rounded"
      return orig_sig(err, result, ctx, config)
    end
  end,
}
