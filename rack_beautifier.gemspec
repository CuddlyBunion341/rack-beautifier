# frozen_string_literal: true

require_relative "lib/rack_beautifier/version"

Gem::Specification.new do |spec|
  spec.name          = "rack_beautifier"
  spec.version       = RackBeautifier::VERSION
  spec.authors       = ["Daniel Bengl"]
  spec.email         = ["daniel.bengl@renuo.ch"]

  spec.summary       = "Rails middleware that beautifies HTML responses via htmlbeautifier"
  spec.description   = spec.summary
  spec.homepage      = "https://github.com/danielbengl/rack-beautifier"
  spec.license       = "MIT"

  spec.files         = Dir["lib/**/*.rb", "README.md"]
  spec.require_paths = ["lib"]

  spec.required_ruby_version = ">= 3.1"

  spec.add_runtime_dependency "htmlbeautifier", ">= 1.4", "< 2"
  spec.add_runtime_dependency "railties", ">= 7.0"
end
