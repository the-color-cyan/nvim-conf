return {
  {
    "nvim-mini/mini.icons",
    opts = function(_, opts)
      if not vim.g.ascii_icons then
        return opts
      end

      -- Use plain ASCII fallbacks instead of Nerd Font glyphs.
      opts.style = "ascii"

      -- LazyVim adds a few explicit Nerd Font glyph overrides; replace them
      -- too so mini.icons does not reintroduce unsupported glyphs.
      opts.file = vim.tbl_deep_extend("force", opts.file or {}, {
        [".keep"] = { glyph = "-", hl = "MiniIconsGrey" },
        ["devcontainer.json"] = { glyph = "D", hl = "MiniIconsAzure" },
      })
      opts.filetype = vim.tbl_deep_extend("force", opts.filetype or {}, {
        dotenv = { glyph = "E", hl = "MiniIconsYellow" },
      })

      return opts
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      if not vim.g.ascii_icons then
        return opts
      end

      -- Replace LazyVim's hard-coded DAP and clock icons in lualine.
      for _, section in ipairs(opts.sections.lualine_x or {}) do
        if type(section) == "table" and type(section[1]) == "function" then
          local ok, value = pcall(section[1])
          if ok and type(value) == "string" and value:find("dap", 1, true) then
            section[1] = function()
              return "DAP " .. require("dap").status()
            end
          end
        end
      end
      for i, section in ipairs(opts.sections.lualine_z or {}) do
        if type(section) == "function" then
          opts.sections.lualine_z[i] = function()
            return os.date("%R")
          end
        end
      end

      return opts
    end,
  },

  {
    "p00f/clangd_extensions.nvim",
    optional = true,
    opts = function(_, opts)
      if not vim.g.ascii_icons then
        return opts
      end

      opts.ast = opts.ast or {}
      opts.ast.role_icons = {
        type = "T",
        declaration = "D",
        expression = "E",
        specifier = "S",
        statement = "S",
        ["template argument"] = "A",
      }
      opts.ast.kind_icons = {
        Compound = "C",
        Recovery = "R",
        TranslationUnit = "U",
        PackExpansion = "P",
        TemplateTypeParm = "T",
        TemplateTemplateParm = "T",
        TemplateParamObject = "T",
      }

      return opts
    end,
  },

  {
    "kristijanhusak/vim-dadbod-ui",
    optional = true,
    init = function()
      if vim.g.ascii_icons then
        vim.g.db_ui_show_database_icon = false
        vim.g.db_ui_use_nerd_fonts = false
      end
    end,
  },
}
