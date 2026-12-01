# Generated on every Bluebox CLI release. Changes made here are overwritten.
class Bluebox < Formula
  desc "Command-line interface for Bluebox"
  homepage "https://docs.bluebox.ai/cli"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.16.0/bluebox_1.16.0_darwin_arm64.tar.gz"
      sha256 "2d7e9e5ea8d239323bfc6641cc47df271451f859730e4eab649ebff31d165f81"
    end
    on_intel do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.16.0/bluebox_1.16.0_darwin_amd64.tar.gz"
      sha256 "121d30f73b1c0c7343eb1945abd5ed6fd80ab15becf0286259613cf0a7ca7b15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.16.0/bluebox_1.16.0_linux_arm64.tar.gz"
      sha256 "72e927fdaa18ac70acdb22600ad3b853412b113d08796565b86f9453535eedc5"
    end
    on_intel do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.16.0/bluebox_1.16.0_linux_amd64.tar.gz"
      sha256 "7be0a312fd81169db31db059b2cbf1d2ab68d51ada73d9ea7601f1266c24b8ce"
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
