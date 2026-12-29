# Check the actual Actions dependency graph using Ruby's bundled YAML parser.
require "yaml"

def load_yaml(path)
  data = YAML.safe_load(File.read(path))
  # Psych interprets the unquoted GitHub trigger key as a YAML 1.1 boolean.
  data["on"] = data.delete(true) if data.key?(true)
  data
end

def check(condition, message)
  abort(message) unless condition
end

ci, release, mac = %w[check release macos-compatibility].map do |name|
  workflow = load_yaml(".github/workflows/#{name}.yml")
  check(workflow["permissions"] == {"contents"=>"read"}, "#{name} permissions")
  workflow["jobs"].each do |job, spec|
    next if spec["uses"]
    check(spec.fetch("timeout-minutes").between?(1, 20), "#{job} timeout")
    check(!spec.key?("permissions") || job == "publish", "#{job} elevated permissions")
  end
  workflow
end
portable = load_yaml(".github/actions/portable/action.yml")
all = [ci, release, mac, portable].inspect
check(!all.include?("continue-on-error") && !all.include?("|| true"), "Errors must propagate")
check(!all.include?("-intel"), "Intel macOS runner")
check(![ci, release].inspect.include?("macos-"), "macOS in release dependency graph")
check(ci["on"].keys.sort == %w[pull_request push workflow_call], "Mandatory triggers")
check(ci["on"]["push"] == {"branches"=>["**"],"tags-ignore"=>["v*"]}, "Tag checks duplicated or branches missing")
jobs = ci["jobs"]
check(jobs.keys.sort == %w[portable validate], "Mandatory job set")
check(jobs["validate"]["runs-on"] == "ubuntu-24.04", "Ubuntu required")
windows = jobs["portable"]
check(windows.dig("strategy","matrix","os") == ["windows-latest"] &&
      windows["runs-on"] == '${{ matrix.os }}' && windows.inspect.include?("X64"), "Windows x64 required")
check(mac["on"].keys.sort == %w[schedule workflow_dispatch] &&
      mac["on"]["schedule"] == [{"cron"=>"23 7 * * 2"}], "Independent weekly/manual check")
apple = mac.dig("jobs","portable")
check(apple["runs-on"] == "macos-26" && apple["steps"].first["run"].include?('test "$(uname -m)" = arm64'), "Apple Silicon required")
[windows, apple].each do |job|
  check(job["steps"].last["uses"] == "./.github/actions/portable", "Shared checks missing")
end
suite = portable.dig("runs","steps",0,"run")
["scripts/package.py --check", "--channel candidate --version 0.2.0-rc.1 --check",
 "scripts/inventory.py --check", "unittest discover"].each do |command|
  check(suite.include?(command), "Missing #{command}")
end

gates = release["jobs"]
check(gates.keys.sort == %w[package publish tag validate], "Unexpected release graph")
check(gates.dig("tag","steps").last["run"].include?("package.from_tag"), "Missing tag validation")
check(gates["validate"] == {"needs"=>"tag","uses"=>"./.github/workflows/check.yml"}, "Mandatory checks bypassed")
check(gates["package"]["needs"] == "validate" && gates["package"].inspect.include?("--verify"), "Packaging gate")
[jobs["validate"], windows, gates["package"]].each do |job|
  check(!job.key?("if") && job["steps"].none? { |step| step.key?("if") }, "Validation may be skipped")
end
pub = gates["publish"]
check(pub["needs"].sort == %w[package validate], "Missing publication dependency")
# No status override such as always(). GitHub's implicit success() must apply.
check(pub["if"] == "github.event_name == 'push' && github.ref_type == 'tag' && github.repository == 'FormaGame/sdk' && !github.event.deleted", "Unsafe publication trigger")
check(pub["environment"] == "sdk-release" && pub["permissions"] == {"contents"=>"write"}, "Unprotected publication")
sign, upload = pub["steps"].last(2)
check(sign["run"].end_with?("--check --production") && sign.dig("env","SDK_SIGNING_KEY") == '${{ secrets.SDK_SIGNING_KEY }}', "Signing missing")
check(upload["run"] == "python3 scripts/publish.py" && !upload.key?("if") && !sign.key?("if"), "Upload must follow successful signing")
check(all.scan("secrets.").length == 1 && all.scan("scripts/publish.py").length == 1, "Secret or upload outside protected step")
puts "SDK workflow gates passed"
