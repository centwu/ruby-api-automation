require_relative 'base_service'

class CompaniesService < BaseService
  RESOURCE = 'companies'

  def get_companies(locale: DEFAULT_LOCALE, quantity: DEFAULT_QUANTITY, seed: nil)
    params = {
      _locale: locale,
      _quantity: quantity,
      _seed: seed
    }.compact

    get(resource: RESOURCE, params: params)
  end
end
