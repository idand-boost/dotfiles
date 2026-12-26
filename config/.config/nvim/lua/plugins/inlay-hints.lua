-- Show LSP inlay hints only on the cursor line.
local ns = vim.api.nvim_create_namespace("cursor_line_inlay_hints")

local function render()
  local buf = vim.api.nvim_get_current_buf()
  local row = vim.api.nvim_win_get_cursor(0)[1] - 1
  vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

  local line = vim.api.nvim_get_current_line()
  local tick = vim.b[buf].changedtick

  for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf, method = "textDocument/inlayHint" })) do
    local params = {
      textDocument = vim.lsp.util.make_text_document_params(buf),
      range = {
        start = { line = row, character = 0 },
        ["end"] = { line = row + 1, character = 0 },
      },
    }
    client:request("textDocument/inlayHint", params, function(err, hints)
      if err or not hints or not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      if vim.b[buf].changedtick ~= tick or vim.api.nvim_get_current_buf() ~= buf then
        return
      end
      if vim.api.nvim_win_get_cursor(0)[1] - 1 ~= row then
        return
      end
      for _, hint in ipairs(hints) do
        if hint.position.line == row then
          local label = hint.label
          if type(label) == "table" then
            label = table.concat(vim.tbl_map(function(part)
              return part.value
            end, label))
          end
          label = (hint.paddingLeft and " " or "") .. label .. (hint.paddingRight and " " or "")
          local col = vim.str_byteindex(line, client.offset_encoding, hint.position.character, false)
          vim.api.nvim_buf_set_extmark(buf, ns, row, col, {
            virt_text = { { label, "LspInlayHint" } },
            virt_text_pos = "inline",
          })
        end
      end
    end, buf)
  end
end

vim.api.nvim_create_autocmd({ "CursorMoved", "InsertLeave", "TextChanged", "LspAttach", "BufEnter" }, {
  group = vim.api.nvim_create_augroup("cursor_line_inlay_hints", { clear = true }),
  callback = vim.schedule_wrap(render),
})

return {
  -- turn off LazyVim's show-everywhere hints
  { "neovim/nvim-lspconfig", opts = { inlay_hints = { enabled = false } } },
}
