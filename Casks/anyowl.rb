cask "anyowl" do
  version "0.1.0"
  sha256 "9bb77abbd3aa84840ca28fc1b93a4f8eb02e42b29b1e408d52c1d01dd7cc7235"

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
