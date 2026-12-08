# frozen_string_literal: true

class Bktec < Formula
  desc "Buildkite Test Engine Client"
  homepage "https://github.com/buildkite/bktest"
  version "3.8.0"

  on_macos do
    on_intel do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.8.0/bktec_3.8.0_darwin_amd64"
      sha256 "81959307566ff6aefb77604d7e4d8a2506656f800d14e820eb0c3a217c4a597e"
      def install
        bin.install "bktec_3.8.0_darwin_amd64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
    on_arm do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.8.0/bktec_3.8.0_darwin_arm64"
      sha256 "9e4cb1deb813f92fbee55795fa709060220550a0952d37497749ae4f534dbaee"
      def install
        bin.install "bktec_3.8.0_darwin_arm64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.8.0/bktec_3.8.0_linux_amd64"
      sha256 "dbbbbca5efcf89aafc9c26a7055e1a61cac9c77523afe75e07631836820ba691"
      def install
        bin.install "bktec_3.8.0_linux_amd64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
    on_arm do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.8.0/bktec_3.8.0_linux_arm64"
      sha256 "bfd09b62da886737c34d7e064a6f50c54b697c2ea6e07cf8b32e952cf0f1077a"
      def install
        bin.install "bktec_3.8.0_linux_arm64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
  end

  test do
    assert_match "v3.8.0", shell_output("#{bin}/bktec --version")
    assert_match "v3.8.0", shell_output("#{bin}/bktest --version")
  end
end
