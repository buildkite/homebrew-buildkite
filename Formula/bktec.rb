# frozen_string_literal: true

class Bktec < Formula
  desc "Buildkite Test Engine Client"
  homepage "https://github.com/buildkite/bktest"
  version "3.9.0"

  on_macos do
    on_intel do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.9.0/bktec_3.9.0_darwin_amd64"
      sha256 "4f9f9b051fdcf6fb73e5c8ee46625d5a82d3fc81c69b4b33da794e73a0f81a38"
      def install
        bin.install "bktec_3.9.0_darwin_amd64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
    on_arm do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.9.0/bktec_3.9.0_darwin_arm64"
      sha256 "656acd271da36d61dc2ca4b5d774de1de32ed3aca45e71fe9bc58c966b3d4e6c"
      def install
        bin.install "bktec_3.9.0_darwin_arm64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.9.0/bktec_3.9.0_linux_amd64"
      sha256 "47d921763f1952456fc7526d5c6acc1afb89363421d8f5b83a782e12ea275d8f"
      def install
        bin.install "bktec_3.9.0_linux_amd64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
    on_arm do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.9.0/bktec_3.9.0_linux_arm64"
      sha256 "ca1868e89f13c190e2be7fc0745084209dd5b4ba9c1581026d2269539b31b343"
      def install
        bin.install "bktec_3.9.0_linux_arm64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
  end

  test do
    assert_match "v3.9.0", shell_output("#{bin}/bktec --version")
    assert_match "v3.9.0", shell_output("#{bin}/bktest --version")
  end
end
