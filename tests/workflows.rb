require "yaml"
files = Dir[".github/workflows/*.yml"]
abort unless files.size >= 2
files.each do |path|
  cfg = YAML.load_file(path)
  abort path unless cfg.fetch("permissions") == {"contents"=>"read"}
  cfg.fetch("jobs").each_value do |job|
    abort path unless job.fetch("timeout-minutes").between?(1,30)
    job.fetch("steps").each do |step|
      action = step["uses"]
      next unless action && !action.start_with?("./")
      abort action unless action.match?(/@[0-9a-f]{40}$/)
    end
  end
end
[File.read(".github/actions/portable/action.yml"),File.read(".github/workflows/check.yml")].each do |text|
  abort if text.match?(/--channel|--target (proposal|candidate)|--production/)
  ["generate.py --check","package.py --check","unittest discover"].each { |gate| abort gate unless text.include?(gate) }
end
puts "Workflow gates passed"

steps = YAML.load_file(".github/workflows/check.yml").fetch("jobs").fetch("validate").fetch("steps")
upload = steps.fetch(-1)
abort unless upload.fetch("uses").start_with?("actions/upload-artifact@")
abort unless upload.fetch("with").fetch("path") == "dist/engineering/"
abort unless upload.fetch("with").fetch("if-no-files-found") == "error"
abort unless steps.fetch(-2).fetch("run").end_with?("integration.py artifact --out dist/engineering")
