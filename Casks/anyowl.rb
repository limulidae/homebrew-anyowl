cask "anyowl" do
  version "0.2.0"
  sha256 "15df480e19b27057cb0a388c10ee89f6a4b610be81ce2d365b13c91b77abc9e3"

  url "https://github.com/limulidae/AnyOwl/releases/download/v#{version}/AnyOwl-Mac.zip"
  name "AnyOwl"
  desc "Lets any app use the AI you already have"
  homepage "https://github.com/limulidae/AnyOwl"

  depends_on macos: :ventura

  # The same as a double click: AnyOwl goes to its place, starts, and starts again when you sign in.
  installer script: {
    executable: "Install AnyOwl.app/Contents/MacOS/anyowl",
    args:       ["--quiet"],
  }
  binary "#{Dir.home}/.local/bin/anyowl"

  # It may be gone already: AnyOwl can also be removed on its own page.
  uninstall script: {
    executable: "/bin/sh",
    args:       ["-c", 'owl="$HOME/.local/bin/anyowl"; [ ! -x "$owl" ] || ANYOWL_BY=homebrew "$owl" uninstall'],
  }

  zap trash: "~/.anyowl"

  caveats "AnyOwl is running. Open it from your applications."
end
