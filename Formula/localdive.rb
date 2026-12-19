class Localdive < Formula
  desc "#1 fully local, free and open source alternative to OpenAI Skydive"
  homepage "https://localdive.mertkayacs.com"
  url "https://github.com/EschatiaLabs/localdive/releases/download/v0.2.5/localdive-0.2.5-py3-none-any.whl"
  version "0.2.5"
  sha256 "3ed239ef14afcf4590550bc8cc012cf0168237aa7d2b42eff1ff1e9e540bd708"
  license "Apache-2.0"

  depends_on "uv"

  def install
    wheel = libexec/"localdive-0.2.5-py3-none-any.whl"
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
