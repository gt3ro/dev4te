# frozen_string_literal: true

# Dev4te for macOS: the app, and the host where none is there yet (https://dev4te.app). The version and the checksum
# are those of the download page.
cask "dev4te" do
  version "1.2.0"
  sha256 "fd01ed5f774a6834e34a3350b8f31aeed783c2e7b7c9629eb3d5c0c8ffa9eacb"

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

  # A `postflight` block and not `postflight_steps`, on purpose: the steps run in a sandbox with a stand-in HOME and
  # have no condition, so they can neither see a host already there nor install one. See the card S10-G1.
  postflight do # rubocop:disable Cask/InstallSteps
    require "digest"
    require "socket"
    require "timeout"
    require "tmpdir"

    # SHA-256 of the host's kit for Apple silicon of THIS version (dev4te-host-macos-arm64.zip). It changes with
    # `version`: at every release it takes the value of that file in the site's list of files, like `sha256` above.
    host_sha256 = "72465384da849f294ff535978040bc27e74e3a00ca7c20a7d5811da657da3d0a"
    by_hand = "curl -fsSL https://dev4te.app/install.sh | sh"

    home = Dir.home
    there = lambda do |*parts|
      path = File.join(home, *parts)
      File.exist?(path) || File.symlink?(path)
    end
    # The host's local link: port 38000 + (user id % 10000), on the loopback interface only.
    listening = lambda do
      Timeout.timeout(2) { TCPSocket.open("127.0.0.1", 38_000 + (Process.uid % 10_000)) { true } }
    rescue SystemCallError, IOError, SocketError, Timeout::Error
      false
    end

    skip = if !ENV.fetch("HOMEBREW_DEV4TE_NO_HOST", "").empty?
      "HOMEBREW_DEV4TE_NO_HOST is set."
    elsif !Hardware::CPU.arm?
      "there is no host for an Intel Mac; the app works with a host on another machine."
    elsif there.call("Library", "Application Support", "Dev4te Host", "current")
      "a host is installed for this user."
    elsif there.call("Library", "LaunchAgents", "app.dev4te.host.plist")
      "a host starts at login for this user."
    elsif there.call(".local", "bin", "dev4te-host")
      "the command dev4te-host is already in ~/.local/bin."
    elsif listening.call
      "a host is running for this user."
    end

    if skip
      ohai "Dev4te's host was not installed: #{skip}"
    else
      stage = "the download"
      begin
        Dir.mktmpdir("dev4te-host-") do |tmp|
          kit = File.join(tmp, "kit.zip")
          system_command "/usr/bin/curl",
                         args:         ["--fail", "--location", "--silent", "--show-error",
                                        "--proto", "=https", "--proto-redir", "=https",
                                        "--connect-timeout", "20", "--max-time", "600",
                                        "--output", kit,
                                        "https://dev4te.app/get/editions/v1/#{version}/dev4te-host-macos-arm64.zip"],
                         must_succeed: true, print_stdout: false, print_stderr: false

          stage = "the checksum check"
          raise "checksum" if Digest::SHA256.file(kit).hexdigest != host_sha256

          stage = "unpacking the kit"
          system_command "/usr/bin/ditto",
                         args:         ["-x", "-k", kit, tmp],
                         must_succeed: true, print_stdout: false, print_stderr: false

          stage = "finding the host's program in the kit"
          program = File.join(tmp, "dev4te-host", "bin", "dev4te-host")
          folders = [File.join(tmp, "dev4te-host"), File.join(tmp, "dev4te-host", "bin")]
          if folders.any? { |folder| File.symlink?(folder) } || File.symlink?(program) ||
             !File.file?(program) || !File.executable?(program)
            raise "program"
          end

          stage = "the host's own install"
          ohai "Installing Dev4te's host #{version}."
          system_command program,
                         args:         ["install"],
                         must_succeed: true, print_stdout: false, print_stderr: false
        end
      rescue
        opoo "Dev4te's host was not installed: #{stage} failed. Install it with: #{by_hand}"
      end
    end
  end

  caveats <<~EOS
    The host runs the agents, terminals and checks. Where no host was there, one was installed for your user: it
    starts when you log in and updates itself. A host that was there is left as it is. Open a new terminal window
    to use its commands (dev4te-host, dev4te, d4); if they are not found, add ~/.local/bin to your PATH.

    To take only the app, and no host: HOMEBREW_DEV4TE_NO_HOST=1 brew install --cask dev4te

    "brew uninstall --cask dev4te" removes the app and leaves the host and your work. To remove the host, run
    "dev4te-host uninstall" (it stops the host and removes its start at login; it keeps its folders and says how to
    remove them), or "dev4te-host uninstall --everything" to delete them and the secrets it stored as well.
  EOS
end
