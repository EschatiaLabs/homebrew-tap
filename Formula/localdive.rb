class Localdive < Formula
  desc "Local voice and computer-use assistant"
  homepage "https://localdive.mertkayacs.com"
  url "https://github.com/EschatiaLabs/localdive/releases/download/v0.2.0/localdive-0.2.0-py3-none-any.whl"
  version "0.2.0"
  sha256 "72bd2f5205756670784914310dd4bd14709ed18d9d7928ebbcdd0577842dab57"
  license "Apache-2.0"

  depends_on "uv"

  def install
    wheel = libexec/"localdive-0.2.0-py3-none-any.whl"
    libexec.install cached_download => wheel.basename
    (bin/"localdive").write <<~SH
      #!/bin/bash
      exec "#{Formula["uv"].opt_bin}/uv" tool run --from "localdive[all] @ file://#{wheel}" localdive "$@"
    SH
    chmod 0755, bin/"localdive"
  end

  test do
    system bin/"localdive", "--version"
  end
end
