return {
  cmd = { "intellij-server", "--stdio" },
  filetypes = { "kotlin" },
  root_markers = {
    "settings.gradle.kts",
    "settings.gradle",
    "build.gradle.kts",
    "build.gradle",
    "pom.xml",
    "workspace.json",
  },
  single_file_support = false,
}
