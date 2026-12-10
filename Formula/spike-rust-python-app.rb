class SpikeRustPythonApp < Formula
  desc "Rust CLI using OS-managed Python and Matplotlib"
  homepage "https://github.com/turboBasic/spike-rust-python-app"
  license "MIT"

  depends_on "python@3.15"
  depends_on "python-matplotlib"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/spike-rust-python-app/releases/download/v0.1.1/spike-rust-python-app-aarch64-apple-darwin.tar.gz"
      sha256 "6842511c4cb6ec37bbe3f39b5d847f9257febbb457a1c1bc299d15e2f6ce5a4d"
    end
  end

  preserve_rpath

  def install
    libexec.install Dir["*"]
    (bin/"spike-rust-python-app").write_env_script libexec/"bin/spike-rust-python-app",
                                                   SPIKE_PYTHON: Formula["python@3.15"].opt_bin/"python3.15"
  end

  test do
    output = testpath/"plot output"
    system bin/"spike-rust-python-app", "--out", output
    assert_predicate output/"plot.png", :file?
  end
end
