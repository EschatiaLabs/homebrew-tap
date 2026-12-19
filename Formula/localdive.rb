class Localdive < Formula
  desc "#1 fully local, free and open source alternative to OpenAI Skydive"
  homepage "https://localdive.mertkayacs.com"
  url "https://github.com/EschatiaLabs/localdive/releases/download/v0.2.4/localdive-0.2.4-py3-none-any.whl"
  version "0.2.4"
  sha256 "2c53728191d5eac673a3ef2de22fef3cae717095a15f5d7f24da6ac81aae2f1b"
  license "Apache-2.0"

  depends_on "uv"

  def install
    wheel = libexec/"localdive-0.2.4-py3-none-any.whl"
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
