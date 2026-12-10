# Generated on every Bluebox CLI release. Changes made here are overwritten.
class Bluebox < Formula
  desc "Command-line interface for Bluebox"
  homepage "https://docs.bluebox.ai/cli"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.17.0/bluebox_1.17.0_darwin_arm64.tar.gz"
      sha256 "c17d85251bbe617f667256d796af769312ec1845e621c94b0d8af17d60e52856"
    end
    on_intel do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.17.0/bluebox_1.17.0_darwin_amd64.tar.gz"
      sha256 "970110dff504645f5c06d1a282bd0e49877b66830a7a613d16334ad1272b0edf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.17.0/bluebox_1.17.0_linux_arm64.tar.gz"
      sha256 "8eddb7c26cb521f05e7ca0ed37d4bb02d70fbf01c1d024904695c72bf5684fb2"
    end
    on_intel do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.17.0/bluebox_1.17.0_linux_amd64.tar.gz"
      sha256 "12af80a175653e690a1ba9553ac70fcbe43f41c1837715aacd8fd06035393f1b"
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
