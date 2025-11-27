class Ascsaver < Formula
  desc "ASCII screensaver for macOS terminal"
  homepage "https://gitlab.com/mezantrop/ascsaver"
  url "https://gitlab.com/mezantrop/ascsaver/-/archive/master/ascsaver-master.zip"
  version "latest"
  license "MIT"

  depends_on "make" => :build

def install
  system "make"  # 또는 swiftc 빌드
  bin.install "ascsaver"

  # 아트 파일 폴더도 share 디렉토리에 설치
  pkgshare.install Dir["ascsaver.art/*"]
end


  test do
    assert_match "Usage", shell_output("#{bin}/ascsaver --help", 1)
  end
end
