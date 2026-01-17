module RequestHelper
  include HTTParty
  headers 'Content-Type' => 'application/json'

  def get_resource(resource:, params: {}, headers: {})
    query = {
      _locale: params.fetch(:_locale, default_locale),
      _quantity: params.fetch(:_quantity, default_quantity),
      _seed: params[:_seed]
    }.merge(params).compact

    url = "#{base_url}/#{api_version}/#{resource}"

    response = HTTParty.get(url, query: query, headers: headers)
    JSON.parse(response.body)
  end

end
