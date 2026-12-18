# Generated on every Bluebox CLI release. Changes made here are overwritten.
class Bluebox < Formula
  desc "Command-line interface for Bluebox"
  homepage "https://docs.bluebox.ai/cli"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.18.0/bluebox_1.18.0_darwin_arm64.tar.gz"
      sha256 "c6d358dbdefbb5e6d31efc3d426f488c1bf6d4070fe5300835f1b691c3092cb9"
    end
    on_intel do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.18.0/bluebox_1.18.0_darwin_amd64.tar.gz"
      sha256 "beeb0fdb6651714bbf92b4f074fea4ddd38aebba18e0ce37909d6b98c0965dce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.18.0/bluebox_1.18.0_linux_arm64.tar.gz"
      sha256 "a5bd125fe6bfd78924582977192c36e053b4c4d47e320ca89ac71b632c4e091a"
    end
    on_intel do
      url "https://github.com/bluebox-hq/bluebox-cli/releases/download/v1.18.0/bluebox_1.18.0_linux_amd64.tar.gz"
      sha256 "6003a585e5b4922c81183be242022f38c08d2cee2b0867253f17b1a93aebec13"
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
