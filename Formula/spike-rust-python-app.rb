class SpikeRustPythonApp < Formula
  desc "Rust CLI with a private Python plotter"
  homepage "https://github.com/turboBasic/spike-rust-python-app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/spike-rust-python-app/releases/download/v0.1.0/spike-rust-python-app-aarch64-apple-darwin.tar.gz"
      sha256 "3b4459e2f8789dee38e4cec582b5ae05143d2eafa908ef973cb028c869365fb9"
    end
  end

  preserve_rpath

  def install
    prefix.install Dir["*"]
  end

  test do
    system bin/"spike-rust-python-app", "--out", testpath
    assert_predicate testpath/"plot.png", :file?
  end
end
