-- plugins/jdtls.lua
return {
  {
    "mfussenegger/nvim-jdtls",
    ft = { "java" },
    config = function()
      local home = os.getenv("HOME")
      local workspace_path = home .. "/.local/share/nvim/jdtls-workspace/"
      local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
      local workspace_dir = workspace_path .. project_name

      local jdtls = require("jdtls")
      local extendedClientCapabilities = jdtls.extendedClientCapabilities

      local config = {
        cmd = {
          "java",
          "-Declipse.application=org.eclipse.jdt.ls.core.id1",
          "-Dosgi.bundles.defaultStartLevel=4",
          "-Declipse.product=org.eclipse.jdt.ls.core.product",
          "-Dlog.protocol=true",
          "-Dlog.level=ALL",
          "-Xmx1g",
          "--add-modules=ALL-SYSTEM",
          "--add-opens",
          "java.base/java.util=ALL-UNNAMED",
          "--add-opens",
          "java.base/java.lang=ALL-UNNAMED",
          "-javaagent:" .. home .. "/.local/share/nvim/mason/packages/jdtls/lombok.jar",
          "-jar",
          vim.fn.glob(home .. "/.local/share/nvim/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_*.jar"),
          "-configuration",
          home .. "/.local/share/nvim/mason/packages/jdtls/config_mac",
          "-data",
          workspace_dir,
        },

        root_dir = require("jdtls.setup").find_root({
          ".git",
          "mvnw",
          "gradlew",
          "pom.xml",
          "build.gradle",
        }),

        settings = {
          java = {
            signatureHelp = { enabled = true },
            extendedClientCapabilities = extendedClientCapabilities,
            maven = { downloadSources = true },
            referencesCodeLens = { enabled = true },
            references = { includeDecompiledSources = true },
            inlayHints = {
              parameterNames = { enabled = "all" },
            },
            format = { enabled = false },
          },
        },

        init_options = {
          bundles = {},
        },
      }

      jdtls.start_or_attach(config)

      local map = vim.keymap.set
      map("n", "<leader>co", jdtls.organize_imports, { desc = "Organize Imports" })
      map("n", "<leader>crv", jdtls.extract_variable, { desc = "Extract Variable" })
      map("v", "<leader>crv", function()
        jdtls.extract_variable(true)
      end)
      map("n", "<leader>crc", jdtls.extract_constant, { desc = "Extract Constant" })
      map("v", "<leader>crc", function()
        jdtls.extract_constant(true)
      end)
      map("v", "<leader>crm", function()
        jdtls.extract_method(true)
      end)
    end,
  },
}
