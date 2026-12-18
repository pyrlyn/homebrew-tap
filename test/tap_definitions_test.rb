# frozen_string_literal: true

# Checks for the tap's formulae and casks, run with Homebrew's own Ruby:
#
#   brew ruby test/tap_definitions_test.rb
#   brew ruby -- test/tap_definitions_test.rb --downloads
#
# Each definition is loaded with Homebrew's path loaders, so a stanza Homebrew
# rejects fails here. With --downloads every url of an enabled definition is
# downloaded and its sha256 compared (network access required).

require "cask/cask_loader"
require "formulary"
require "digest"
require "net/http"
require "uri"

# Helpers and checks for the tap definitions.
module TapDefinitionsTest
  ROOT = Pathname(__dir__).parent.freeze
  # The literal `#{version}` placeholder as it appears in url strings.
  VERSION_TOKEN = "\#{version}"
  FAILURES = []

  module_function

  def check(name)
    yield
    puts "ok   #{name}"
  rescue Exception => e # rubocop:disable Lint/RescueException -- report load errors too
    FAILURES << name
    puts "FAIL #{name}: #{e.class}: #{e.message}"
  end

  def load_cask(file)
    Cask::CaskLoader::FromPathLoader.new(ROOT/file).load(config: nil)
  end

  def load_formula(file)
    Formulary::FromPathLoader.new(ROOT/file).get_formula(File.basename(file, ".rb"))
  end

  def fetch(url, limit = 5)
    raise "too many redirects for #{url}" if limit.zero?

    response = Net::HTTP.get_response(URI(url))
    case response
    when Net::HTTPSuccess then response.body
    when Net::HTTPRedirection then fetch(response["location"], limit - 1)
    else raise "#{url} returned HTTP #{response.code}"
    end
  end

  def check_download(label, url, sha256)
    actual = Digest::SHA256.hexdigest(fetch(url))
    return if actual == sha256

    raise "#{label}: sha256 mismatch for #{url}: expected #{sha256}, got #{actual}"
  end

  def definitions(dir)
    Dir[ROOT/dir/"*.rb"].map { |f| Pathname(f).relative_path_from(ROOT).to_s }.sort
  end

  def run(downloads:)
    casks = definitions("Casks")
    formulae = definitions("Formula")
    loaded_casks = {}
    loaded_formulae = {}

    casks.each do |file|
      check("#{file} loads with Cask::CaskLoader") { loaded_casks[file] = load_cask(file) }
    end
    formulae.each do |file|
      check("#{file} loads with Formulary") { loaded_formulae[file] = load_formula(file) }
    end

    # Casks have no `test` stanza: `test do` resolves to Kernel#test and makes
    # the cask unreadable. Catch it in the source as well, with a clear message.
    casks.each do |file|
      check("#{file} declares no formula-only `test do` block") do
        hit = File.readlines(ROOT/file).index { |line| line.match?(/^\s*test do\b/) }
        if hit
          line_no = hit + 1
          raise "#{file}:#{line_no}: casks have no `test` stanza"
        end
      end
    end

    check_mailune_disabled(loaded_casks["Casks/mailune.rb"])
    check_downloads(casks, formulae, loaded_formulae) if downloads

    puts FAILURES.empty? ? "All checks passed" : "#{FAILURES.size} check(s) failed"
    FAILURES.empty? ? 0 : 1
  end

  def check_mailune_disabled(mailune)
    return if mailune.nil?

    check("Casks/mailune.rb is disabled while its repository is private") do
      public_repo = begin
        response = Net::HTTP.get_response(URI("https://api.github.com/repos/pyrlyn/mailune"))
        response.is_a?(Net::HTTPSuccess)
      rescue
        nil
      end
      if public_repo == false && !mailune.disabled?
        raise "Casks/mailune.rb: pyrlyn/mailune is private but the cask is not disabled"
      end
    end
  end

  # url, version and sha256 are read from the source, so a definition that
  # fails to load is still checked, and Linux formula urls are checked on macOS.
  def check_downloads(casks, formulae, loaded_formulae)
    casks.each do |file|
      source = File.read(ROOT/file)
      next if source.match?(/^\s*disable!/)

      check("#{file} url downloads and matches sha256") do
        version = source[/^\s*version "([^"]+)"/, 1] || raise("#{file}: no version")
        url = source[/^\s*url "([^"]+)"/, 1] || raise("#{file}: no url")
        sha = source[/^\s*sha256 "([0-9a-f]{64})"/, 1] || raise("#{file}: no sha256")
        check_download(file, url.gsub(VERSION_TOKEN, version), sha)
      end
    end

    formulae.each do |file|
      check("#{file} urls download and match sha256") do
        formula = loaded_formulae[file] || raise("#{file} did not load")
        version = formula.version.to_s
        pairs = File.read(ROOT/file).scan(/^\s*url "([^"]+)"\s*\n\s*sha256 "([0-9a-f]{64})"/)
        raise "#{file}: no url/sha256 pairs found" if pairs.empty?

        pairs.each { |url, sha| check_download(file, url.gsub(VERSION_TOKEN, version), sha) }
      end
    end
  end
end

exit TapDefinitionsTest.run(downloads: ARGV.include?("--downloads"))
