# typed: strict
# frozen_string_literal: true

# Written by scripts/formula.sh in venule-editor/venule. Changes here are lost with the next release.
class Venule < Formula
  desc "Small modal editor for the terminal that shows you the keys as you go"
  homepage "https://github.com/venule-editor/venule"
  # Homebrew would read 64 from the file name.
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/venule-editor/venule/releases/download/v0.1.0/venule_0.1.0_darwin_arm64.tar.gz"
      sha256 "b5a3fe7e0a17a6974cb892a89cee078555c5c7ee3680054fa427001e09c9d245"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venule-editor/venule/releases/download/v0.1.0/venule_0.1.0_linux_arm64.tar.gz"
      sha256 "c785e62e6082686e018e3383dcfd0c52eb768cdfaee34de91d69d3cc73c67992"
    end
    on_intel do
      url "https://github.com/venule-editor/venule/releases/download/v0.1.0/venule_0.1.0_linux_amd64.tar.gz"
      sha256 "7980ac60680f106992a025d8d85a4699b13c4fd9a17e03b02910853afc359afb"
    end
  end

  def install
    bin.install "ven"
    prefix.install "licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ven --version")
  end
end
