class Localdive < Formula
  desc "Local voice and computer-use assistant"
  homepage "https://localdive.mertkayacs.com"
  url "https://github.com/EschatiaLabs/localdive/releases/download/v0.1.0/localdive-0.1.0-py3-none-any.whl"
  version "0.1.0"
  sha256 "118121dade7d423f3a140388530b9a844530cbbcaf83bf64337fcf2c276b7976"
  license "Apache-2.0"

  depends_on "uv"

  def install
    wheel = libexec/"localdive-0.1.0-py3-none-any.whl"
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
