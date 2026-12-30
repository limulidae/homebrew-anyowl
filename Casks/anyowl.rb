cask "anyowl" do
  version "0.1.1"
  sha256 "d0e56e90e614858db1ebb32e320c83e2f36cb3c73a2d76d97213a146c8f3b64d"

  url "https://github.com/limulidae/AnyOwl/releases/download/v#{version}/AnyOwl-Mac.zip"
  name "AnyOwl"
  desc "Lets any app use the AI you already have"
  homepage "https://github.com/limulidae/AnyOwl"

  depends_on macos: :monterey

  # The same as a double click: AnyOwl goes to its place, starts, and starts again when you sign in.
  installer script: {
    executable: "Install AnyOwl.app/Contents/MacOS/anyowl",
    args:       ["--quiet"],
  }

  # It may be gone already: AnyOwl can also be removed on its own page.
  uninstall script: {
    executable: "/bin/sh",
    args:       ["-c", 'owl="$HOME/.local/bin/anyowl"; if [ -x "$owl" ]; then "$owl" uninstall; fi'],
  }

  zap trash: "~/.anyowl"

  caveats "AnyOwl is running. Open it from your applications."
end
