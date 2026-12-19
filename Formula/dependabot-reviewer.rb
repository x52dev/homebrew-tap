class DependabotReviewer < Formula
  # x52-release-tools: begin metadata
  desc "Review, close, rebase, recreate, and merge Dependabot pull requests across GitHub repositories"
  homepage "https://github.com/robjtede/dependabot-reviewer"
  version "0.2.0"
  license "MIT OR Apache-2.0"
  # x52-release-tools: end metadata

  on_macos do
    # x52-release-tools: begin macos artifacts
    on_arm do
      url "https://github.com/robjtede/dependabot-reviewer/releases/download/v0.2.0/dependabot-reviewer-aarch64-apple-darwin.tar.gz"
      sha256 "ed5c4b05c028426d40364476295fdb78ee798f4dfa6286f49cfd4bd8a360044a"
    end

    on_intel do
      url "https://github.com/robjtede/dependabot-reviewer/releases/download/v0.2.0/dependabot-reviewer-x86_64-apple-darwin.tar.gz"
      sha256 "b4172f0fa8e123fbbf7a0ef9b221ae82f4a61b71ea2164ce2fc476a0d9f47ed1"
    end
    # x52-release-tools: end macos artifacts

    def install
      bin.install "dependabot-reviewer"
    end

    test do
      assert_match version.to_s, shell_output("#{bin}/dependabot-reviewer --version")
    end
  end
end
