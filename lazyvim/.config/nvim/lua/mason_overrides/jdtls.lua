-- Copy of the mason-registry jdtls spec (Linux only), using the permanent
-- milestone download instead of a snapshot that Eclipse has deleted.
return {
  name = "jdtls",
  description = "Java language server.",
  homepage = "https://github.com/eclipse/eclipse.jdt.ls",
  licenses = { "EPL-2.0" },
  languages = { "Java" },
  categories = { "LSP" },
  source = {
    id = "pkg:generic/eclipse/eclipse.jdt.ls@v1.64.0",
    download = {
      {
        target = "linux",
        files = {
          ["jdtls.tar.gz"] = "https://download.eclipse.org/jdtls/milestones/1.64.0/jdt-language-server-1.64.0-202612071418.tar.gz",
          ["lombok.jar"] = "https://projectlombok.org/downloads/lombok.jar",
        },
        config = "config_linux/",
      },
    },
  },
  schemas = {
    lsp = "vscode:https://raw.githubusercontent.com/redhat-developer/vscode-java/master/package.json",
  },
  bin = { jdtls = "python:bin/jdtls" },
  share = {
    ["jdtls/lombok.jar"] = "lombok.jar",
    ["jdtls/plugins/"] = "plugins/",
    ["jdtls/plugins/org.eclipse.equinox.launcher.jar"] = "plugins/org.eclipse.equinox.launcher_1.8.0.v20260804-1928.jar",
    ["jdtls/config/"] = "{{source.download.config}}",
  },
  neovim = { lspconfig = "jdtls" },
}
