class Localdive < Formula
  desc "Local voice and computer-use assistant"
  homepage "https://localdive.mertkayacs.com"
  url "https://github.com/EschatiaLabs/localdive/releases/download/v0.2.3/localdive-0.2.3-py3-none-any.whl"
  version "0.2.3"
  sha256 "d11f60cc38affc1b43f79e5e96414f4ea981debdfc6f654e09d0ea02a6c4b070"
  license "Apache-2.0"

  depends_on "uv"

  def install
    wheel = libexec/"localdive-0.2.3-py3-none-any.whl"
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
