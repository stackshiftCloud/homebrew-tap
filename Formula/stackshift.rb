class Stackshift < Formula
  desc "Manage StackShift from the command-line"
  homepage "https://stackshift.cloud/"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/stackshiftCloud/stackshift-cli/releases/download/v1.0.31/stackshift_darwin_arm64.tar.gz"
      sha256 "eba8f35d7abeb34921baa7356ad94aa4689f10f7b3a469f11bbaa9b2e07c33d2"
    end
    on_intel do
      url "https://github.com/stackshiftCloud/stackshift-cli/releases/download/v1.0.31/stackshift_darwin_amd64.tar.gz"
      sha256 "4b3c05985c160c34c4754080959fa999157a0a58eb1ef9c95bf9bda6e0ea48a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stackshiftCloud/stackshift-cli/releases/download/v1.0.31/stackshift_linux_arm64.tar.gz"
      sha256 "d9305ddfad32de381e63cc111dc8dd02693a2f1cb4566e026ead249fa321bf5d"
    end
    on_intel do
      url "https://github.com/stackshiftCloud/stackshift-cli/releases/download/v1.0.31/stackshift_linux_amd64.tar.gz"
      sha256 "ed46c739dc214783a1de4bf174ff61c87da912a1dc45769764bc08115d0b472b"
    end
  end

  def install
    bin.install "stackshift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stackshift version")
  end
end
