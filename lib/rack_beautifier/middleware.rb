# frozen_string_literal: true

require "htmlbeautifier"

module RackBeautifier
  class Middleware
    def initialize(app)
      @app = app
    end

    def call(env)
      status, headers, body = @app.call(env)

      return [status, headers, body] unless html_response?(headers)

      aggregated = +""
      begin
        body.each { |chunk| aggregated << chunk.to_s }
      ensure
        body.close if body.respond_to?(:close)
      end

      beautified = HtmlBeautifier.beautify(aggregated)
      new_headers = headers.dup
      new_headers.delete("ETag")
      new_headers["Content-Length"] = beautified.bytesize.to_s

      [status, new_headers, [beautified]]
    end

    private

    def html_response?(headers)
      content_type = headers["Content-Type"]
      content_type&.include?("text/html")
    end
  end
end
