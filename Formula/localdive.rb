class Localdive < Formula
  desc "Local voice and computer-use assistant"
  homepage "https://localdive.mertkayacs.com"
  url "https://github.com/EschatiaLabs/localdive/releases/download/v0.2.2/localdive-0.2.2-py3-none-any.whl"
  version "0.2.2"
  sha256 "6a6844ae80b82c154cb0c56c6785a21407a93669acf4601b30d5f7e9031f5017"
  license "Apache-2.0"

  depends_on "uv"

  def install
    wheel = libexec/"localdive-0.2.2-py3-none-any.whl"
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
