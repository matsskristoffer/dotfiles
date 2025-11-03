--------------------------------------------------------------------------------
-- LSP
--------------------------------------------------------------------------------

-- ts_ls
vim.lsp.config("ts_ls", {
	settings = {
		typescript = {
			inlayHints = {
				includeInlayParameterNameHints = "all",
				includeInlayParameterNameHintsWhenArgumentMatchesName = false,
				includeInlayFunctionParameterTypeHints = true,
				includeInlayVariableTypeHints = true,
				includeInlayPropertyDeclarationTypeHints = true,
				includeInlayFunctionLikeReturnTypeHints = true,
				includeInlayEnumMemberValueHints = true,
			},
		},
	},
})

--vim.lsp.enable("ts_ls")


-- lua
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = {
				disable = {
					"missing-fields",
					"undefined-global",
				},
			},
		},
	},
})

--vim.lsp.enable("lua_ls")

-- python
vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = {
			inlayHints = true,
			analysis = {
				diagnosticSeverityOverrides = {
					reportUnusedImport = "none",
					reportUnusedVariable = "none",
					reportAttributeAccessIssue = "none",
					reportUnusedClass = "none",
					reportUnusedFunction = "none",
					reportDuplicateImport = "none",
					reportArgumentType = "error",
				},
				typeCheckingMode = "standard",
			},
		},
	},
})

--vim.lsp.enable("basedpyright")

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup('lsp_attach_disable_ruff_hover', { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client == nil then
      return
    end
    if client.name == 'ruff' then
      -- Disable hover in favor of Pyright
      client.server_capabilities.hoverProvider = false
    end
  end,
  desc = 'LSP: Disable hover capability from Ruff',
})

-- bash
vim.lsp.config("bashls", {
	settings = {
		bashIde = {
			shellcheckArguments = {
				"--exclude=SC1090,SC1091,SC2076,SC2164",
			},
		},
	},
})

--vim.lsp.enable("bashls")

-- cpp
vim.lsp.config("clangd", {
	cmd = {
		"clangd",
		"--fallback-style=llvm",
		"--header-insertion=iwyu",
		"-j=4",
	},
})

vim.lsp.config('ruff', {
  init_options = {
    settings = {
      -- Ruff language server settings go here
    }
  }
})

require('lspconfig').pyright.setup {
  settings = {
    pyright = {
      -- Using Ruff's import organizer
      disableOrganizeImports = true,
    },
    python = {
      analysis = {
        -- Ignore all files for analysis to exclusively use Ruff for linting
        ignore = { '*' },
      },
    },
  },
}

--vim.lsp.enable('ruff')
