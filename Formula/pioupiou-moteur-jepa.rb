# © 2026 Tony dev web. SPDX-License-Identifier: MIT
class PioupiouMoteurJepa < Formula
  desc "Moteur d'inference JEPA open source en Rust, CPU, GGUF, serveur compatible OpenAI"
  homepage "https://ricuicui.com/modeles/pioupiou-moteur-jepa"
  url "https://github.com/ricuicui/pioupiou-moteur-jepa/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0be3da15a7c3d657e150db5687a7169c90b91f71eede35456e95eae37eff45df"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "jepa", shell_output("#{bin}/jepa-cli --help 2>&1", 0..2)
  end
end
