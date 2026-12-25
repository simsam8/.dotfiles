-- Temporary: mason-registry's jdtls v1.64.0 download URL is a 404.
-- Once https://github.com/mason-org/mason-registry/issues/18479 is fixed,
-- delete this file and lua/mason_overrides/.
return {
  "mason-org/mason.nvim",
  opts = {
    registries = {
      "lua:mason_overrides", -- first match wins
      "github:mason-org/mason-registry",
    },
  },
}
