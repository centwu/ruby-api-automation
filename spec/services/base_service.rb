require 'httparty'
require 'uri'

class BaseService
  include HTTParty
  base_uri BASE_URL

  def get(resource:, params: {}, headers: {})
    query = params.compact
    url = "/v2/#{resource}?#{URI.encode_www_form(query)}"
    puts "Request URL: #{self.class.base_uri}#{url}"
    response = self.class.get(url, headers: default_headers.merge(headers))
    JSON.parse(response.body)
  end

  private

  def default_headers
    { "User-Agent" => "Mozilla/5.0 (Macintosh; Intel Mac OS X)" }
  end
end
