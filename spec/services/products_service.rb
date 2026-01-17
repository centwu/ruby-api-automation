require_relative 'base_service'

class ProductsService < BaseService
  RESOURCE = 'products'

  def get_products(locale: DEFAULT_LOCALE, quantity: DEFAULT_QUANTITY, seed: nil, taxes: nil, categories_type: nil, price_min: nil, price_max: nil)
    params = {
      _locale: locale,
      _quantity: quantity,
      _seed: seed,
      _taxes: taxes&.to_i,
      _categories_type: categories_type,
      _price_min: price_min&.to_f,
      _price_max: price_max&.to_f
    }.compact

    get(resource: RESOURCE, params: params)
  end
end
