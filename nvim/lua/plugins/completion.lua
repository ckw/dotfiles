return {
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-vsnip",
      "hrsh7th/vim-vsnip",
    },
    config = function()
      local cmp = require("cmp")

      -- Move through the menu when it is open, otherwise act as the plain key
      local function when_visible(action)
        return cmp.mapping(function(fallback)
          if cmp.visible() then
            action()
          else
            fallback()
          end
        end, { "i", "s" })
      end

      cmp.setup({
        mapping = cmp.mapping.preset.insert({
          ["<Tab>"] = when_visible(cmp.select_next_item),
          ["<C-Tab>"] = when_visible(cmp.select_prev_item),
          ["<C-l>"] = cmp.mapping.confirm({ select = true }),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<C-j>"] = cmp.mapping.scroll_docs(4),
          ["<C-k>"] = cmp.mapping.scroll_docs(-4),
        }),
        sources = cmp.config.sources({
          { name = "buffer" },
          { name = "path" },
        }),
      })
    end,
  },
}
