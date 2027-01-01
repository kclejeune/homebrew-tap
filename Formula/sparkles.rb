class Sparkles < Formula
  desc "Fuseki-compatible RDF store, SPARQL engine, and offline CLI tools"
  homepage "https://sparkles.kclj.io/"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kclejeune/sparkles/releases/download/v0.1.0/sparkles-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "3ff313592a586ae7dee3fd8082a33ea3947e57fdd32d33eea91ddab8fba76466"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kclejeune/sparkles/releases/download/v0.1.0/sparkles-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11e06f110c3c81f74765e6f39419ea78050ce7f7929e4cc1a9b5d44a8d247be4"
    end

    on_intel do
      url "https://github.com/kclejeune/sparkles/releases/download/v0.1.0/sparkles-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6ec7519f2f3c83feade390e9fdc351dd99a4f1f3116d2e7e3f990bb78e35478"
    end
  end

  def install
    bin.install "bin/sparkles"
    man1.install Dir["share/man/man1/*.1"] if Dir.exist?("share/man/man1")
    bash_completion.install "share/bash-completion/completions/sparkles" => "sparkles" if File.exist?("share/bash-completion/completions/sparkles")
    zsh_completion.install "share/zsh/site-functions/_sparkles" => "_sparkles" if File.exist?("share/zsh/site-functions/_sparkles")
    fish_completion.install "share/fish/vendor_completions.d/sparkles.fish" if File.exist?("share/fish/vendor_completions.d/sparkles.fish")
    doc.install Dir["share/doc/sparkles/*"] if Dir.exist?("share/doc/sparkles")
  end

  def post_install
    (var/"sparkles").mkpath
    (var/"log").mkpath
  end

  service do
    run [opt_bin/"sparkles", "serve", "--data-dir", var/"sparkles", "--host", "127.0.0.1", "--port", "3030"]
    keep_alive true
    working_dir var/"sparkles"
    log_path var/"log/sparkles.log"
    error_log_path var/"log/sparkles.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sparkles tools version")
  end
end
