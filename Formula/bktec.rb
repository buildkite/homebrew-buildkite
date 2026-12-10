# frozen_string_literal: true

class Bktec < Formula
  desc "Buildkite Test Engine Client"
  homepage "https://github.com/buildkite/bktest"
  version "3.8.1"

  on_macos do
    on_intel do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.8.1/bktec_3.8.1_darwin_amd64"
      sha256 "d5da1f5f8e95c733c2318a57520bbf99e75cec5433a31bfc7df83f23222e6199"
      def install
        bin.install "bktec_3.8.1_darwin_amd64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
    on_arm do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.8.1/bktec_3.8.1_darwin_arm64"
      sha256 "73d61660b716fb8439bca22bdb39c2ebd4e699ffd43bd71ab2020a5ddffd97d9"
      def install
        bin.install "bktec_3.8.1_darwin_arm64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.8.1/bktec_3.8.1_linux_amd64"
      sha256 "8c9a564f58327d66d62b18585005273bc6308dcb9a467565cd626985369df675"
      def install
        bin.install "bktec_3.8.1_linux_amd64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
    on_arm do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.8.1/bktec_3.8.1_linux_arm64"
      sha256 "3a19af9bb10ec3fd302541bfc82d276782dc42862cb94849e86a41d86cfb4fe1"
      def install
        bin.install "bktec_3.8.1_linux_arm64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
  end

  test do
    assert_match "v3.8.1", shell_output("#{bin}/bktec --version")
    assert_match "v3.8.1", shell_output("#{bin}/bktest --version")
  end
end
