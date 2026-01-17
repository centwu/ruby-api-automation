require_relative 'base_service'

class UsersService < BaseService
  RESOURCE = 'users'

  def get_users(locale: DEFAULT_LOCALE, quantity: DEFAULT_QUANTITY, seed: nil, gender: nil)
    params = {
      _locale: locale,
      _quantity: quantity,
      _seed: seed,
      _gender: gender
    }.compact

    get(resource: RESOURCE, params: params)
  end
end
