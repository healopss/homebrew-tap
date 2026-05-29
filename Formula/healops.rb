# Homebrew formula for the HealOps CLI.
#
# This file lives in the healopss/homebrew-tap repo at Formula/healops.rb.
# Version and SHA256 values are updated automatically by the release workflow
# in healopss/opensre via the HOMEBREW_TAP_HEALOPS_TOKEN secret.
#
# Manual install:
#   brew tap healopss/tap
#   brew install healopss/tap/healops

class Healops < Formula
  desc "AI SRE agent for automated incident investigation and root cause analysis"
  homepage "https://healops.ai"
  version "PLACEHOLDER"

  on_macos do
    on_arm do
      url "https://github.com/healopss/opensre/releases/download/v#{version}/opensre_#{version}_darwin-arm64.tar.gz"
      sha256 "PLACEHOLDER_DARWIN_ARM64"
    end
    on_intel do
      url "https://github.com/healopss/opensre/releases/download/v#{version}/opensre_#{version}_darwin-x64.tar.gz"
      sha256 "PLACEHOLDER_DARWIN_X64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/healopss/opensre/releases/download/v#{version}/opensre_#{version}_linux-arm64.tar.gz"
      sha256 "PLACEHOLDER_LINUX_ARM64"
    end
    on_intel do
      url "https://github.com/healopss/opensre/releases/download/v#{version}/opensre_#{version}_linux-x64.tar.gz"
      sha256 "PLACEHOLDER_LINUX_X64"
    end
  end

  def install
    # The archive contains the binary named `opensre`; install it as `healops`
    bin.install "opensre" => "healops"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/healops --version 2>&1")
  end
end
