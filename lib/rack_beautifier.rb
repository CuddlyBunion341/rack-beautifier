# frozen_string_literal: true

require_relative "rack_beautifier/version"
require_relative "rack_beautifier/middleware"
require_relative "rack_beautifier/railtie" if defined?(Rails::Railtie)

module RackBeautifier
end
