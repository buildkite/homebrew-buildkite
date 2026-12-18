# frozen_string_literal: true

class Bktec < Formula
  desc "Buildkite Test Engine Client"
  homepage "https://github.com/buildkite/bktest"
  version "3.10.0"

  on_macos do
    on_intel do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.10.0/bktec_3.10.0_darwin_amd64"
      sha256 "a2aa53146909dfab082f5c00ca06b9ad0878984f550e913c39dc7349de2897ec"
      def install
        bin.install "bktec_3.10.0_darwin_amd64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
    on_arm do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.10.0/bktec_3.10.0_darwin_arm64"
      sha256 "3264b88288f5348dc15e8234b43cf45f9a099532856f37f268df7629c982eae8"
      def install
        bin.install "bktec_3.10.0_darwin_arm64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.10.0/bktec_3.10.0_linux_amd64"
      sha256 "7470a929aea33f0e261049bb01c087d30a2f4a61b498ed9fbbe5d5c47cefc339"
      def install
        bin.install "bktec_3.10.0_linux_amd64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
    on_arm do
      url "https://github.com/buildkite/test-engine-client/releases/download/v3.10.0/bktec_3.10.0_linux_arm64"
      sha256 "4444551a033f9071d5b6c663ef0de9dd3261ac94dc19f3510e632822e7f6e3df"
      def install
        bin.install "bktec_3.10.0_linux_arm64" => "bktec"
        bin.install_symlink bin/"bktec" => "bktest"
      end
    end
  end

  test do
    assert_match "v3.10.0", shell_output("#{bin}/bktec --version")
    assert_match "v3.10.0", shell_output("#{bin}/bktest --version")
  end
end
