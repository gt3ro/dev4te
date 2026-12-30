# Dev4te for macOS: the app (https://dev4te.app). The version and the checksum are those of the download page.
cask "dev4te" do
  version "1.1.0"
  sha256 "67752ee594dcc0d9d1a37907415c348be7f885a4794e1375cfba1c63507cfe22"

  url "https://dev4te.app/get/editions/v1/#{version}/dev4te-macos.dmg"
  name "Dev4te"
  desc "Orchestrator for AI coding agents and development IDE"
  homepage "https://dev4te.app/"

  livecheck do
    url "https://dev4te.app/download"
    regex(%r{editions/v1/(\d+(?:\.\d+)+)/dev4te-macos\.dmg}i)
  end

  depends_on macos: :monterey

  app "Dev4te.app"
end
