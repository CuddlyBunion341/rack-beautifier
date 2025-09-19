# frozen_string_literal: true

require "rails/railtie"
require_relative "middleware"

module RackBeautifier
  class Railtie < Rails::Railtie
    initializer "rack_beautifier.middleware" do |app|
      app.middleware.use RackBeautifier::Middleware
    end
  end
end
