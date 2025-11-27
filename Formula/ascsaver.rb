class Ascsaver < Formula
  desc "ASCII screensaver for macOS terminal"
  homepage "https://gitlab.com/mezantrop/ascsaver"
  url "https://gitlab.com/mezantrop/ascsaver/-/archive/master/ascsaver-master.zip"
  version "latest"
  license "MIT"

  depends_on "make" => :build

  def install
    system "make"
    bin.install "ascsaver"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/ascsaver --help", 1)
  end
end
