return {
  'stevearc/conform.nvim',
  lazy = true,
  cmd = 'ConformInfo',
  opts = {
    formatters_by_ft = {
      lua = { 'stylua' },
      c = { 'clang-format' },
      cpp = { 'clang-format' },
      javascript = { 'prettierd', 'prettier' },
      html = { 'prettierd', 'prettier' },
      css = { 'prettierd', 'prettier' },
      java = { 'google-java-format' },
      nix = { 'nixfmt' },
    },
    formatters = {
      stylua = {
        args = {
          '--search-parent-directories',
          '--stdin-filepath',
          '$FILENAME',
          '--indent-type',
          'Spaces',
          '--indent-width',
          '2',
          '--quote-style',
          'AutoPreferSingle',
          '-',
        },
      },
      ['google-java-format'] = {
        args = {
          '--aosp',
          '-',
        },
      },
    },
    --[[
    format_on_save = {
      timeout_ms = 500,
      lsp_fallback = true,
    },
  },
    --]]
  },
  config = function(_, opts)
    require('conform').setup(opts)
  end,
  keys = {
    {
      '<leader>FF',
      function()
        require('conform').format({ lsp_fallback = true, async = true })
      end,
      desc = 'Format file (async)',
    },
  },
}
