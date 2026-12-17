class Localdive < Formula
  desc "Local voice and computer-use assistant"
  homepage "https://localdive.mertkayacs.com"
  url "https://github.com/EschatiaLabs/localdive/releases/download/v0.2.1/localdive-0.2.1-py3-none-any.whl"
  version "0.2.1"
  sha256 "972743f862c63b8129a79b943028137981a7680719f0ff0400050502de5721ef"
  license "Apache-2.0"

  depends_on "uv"

  def install
    wheel = libexec/"localdive-0.2.1-py3-none-any.whl"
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
