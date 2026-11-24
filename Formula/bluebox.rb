# Generated on every Bluebox CLI release. Changes made here are overwritten.
class Bluebox < Formula
  desc "Command-line interface for Bluebox"
  homepage "https://docs.bluebox.ai/cli"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.15.0/bluebox_1.15.0_darwin_arm64.tar.gz"
      sha256 "b2d9ff780ae079115a85f7cb7de48682a5f7b17a06fe81bff44f8a34d8e77bcc"
    end
    on_intel do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.15.0/bluebox_1.15.0_darwin_amd64.tar.gz"
      sha256 "2287b06e69b2a040076bf53d050edea9309d1e0c74aa122755cc60fb41647201"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.15.0/bluebox_1.15.0_linux_arm64.tar.gz"
      sha256 "2865ae21ab524934a1938e5ec740e086b902a0a539a1aab48a284763b22a01b2"
    end
    on_intel do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.15.0/bluebox_1.15.0_linux_amd64.tar.gz"
      sha256 "72b4d6f4a9fffc3d6fa7a9f15ba904aa5a6ad89980682029b474a41905ea4e79"
    end
  end

  def install
    bin.install "bluebox"
    bash_completion.install "completions/bluebox.bash" => "bluebox"
    zsh_completion.install "completions/bluebox.zsh" => "_bluebox"
    fish_completion.install "completions/bluebox.fish"
    prefix.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/bluebox version")
    assert_match "brew upgrade bluebox-hq/tap/bluebox", shell_output("#{bin}/bluebox update")
  end
end
