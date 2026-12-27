# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name = "florida_deed_tax"
  s.version = "0.1.0"
  s.summary = "Florida documentary stamp tax on deeds and mortgages"
  s.authors = ["Dan Marusin"]
  s.homepage = "https://danmarusinhomes.com/tools/florida-doc-stamp-calculator/"
  s.license = "MIT"
  s.required_ruby_version = ">= 3.0"
  s.files = Dir["lib/**/*.rb"] + ["README.md", "LICENSE.txt"]
end
