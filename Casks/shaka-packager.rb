cask "shaka-packager" do
  version "3.9.3"
  sha256 arm:   "b3049e743451aab5c2cd7b1316a4ce055682c41effe06a49e2e6c95a9243d351",
        intel:  "64f0fece6a5f80603d9f19b3adc70e626303feb63b459fd599132632b8e76420"
  arch arm: "arm64", intel: "x64"

  url "https://github.com/shaka-project/shaka-packager/releases/download/v#{version}/packager-osx-#{arch}"
  name "Shaka Packager"
  desc "Packager for DASH and HLS streaming"
  homepage "https://github.com/shaka-project/shaka-packager"

  livecheck do
    url :url
    strategy :page_match
    regex(%r{href=.*?/v?(\d+(?:\.\d+)+)/packager-osx-(?:arm64|x64)}i)
  end

  binary "packager-osx-#{arch}", target: "packager"

  # No zap stanza required

  caveats <<~EOS
    To use `packager`, run the following command in your terminal:
      packager --help
  EOS
end
