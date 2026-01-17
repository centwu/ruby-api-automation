require_relative '../spec_helper'
require_relative '../services/products_service'
require_relative '../models/product'

RSpec.describe ProductsService do
  let(:service) { ProductsService.new }

  it 'returns default number of products with nested images' do
    response = service.get_products
    expect(response['code']).to eq(200)
    expect(response['status']).to eq('OK')
    expect(response['data']).not_to be_empty

    product_data = response['data'].first
    product = Product.new(product_data)
    expect(product.valid?).to be true
    expect(product.images).not_to be_empty
    expect(product.categories).not_to be_empty
  end

  it 'supports _quantity parameter' do
    quantity = 3
    response = service.get_products(quantity: quantity)
    expect(response['data'].size).to eq(quantity)
  end

  it 'supports _locale parameter' do
    response = service.get_products(locale: 'fr_FR')
    expect(response['locale']).to eq('fr_FR')
  end

  it 'supports _seed parameter for deterministic results' do
    seed = 54321
    first = service.get_products(seed: seed)
    second = service.get_products(seed: seed)
    expect(first['data']).to eq(second['data'])
  end

  it 'supports optional _taxes and _categories_type parameters' do
    response = service.get_products(quantity: 2, taxes: 12, categories_type: 'uuid')
    expect(response['data'].all? { |p| p['taxes'] == 12 }).to be true
  end

  it 'supports optional _price_min and _price_max parameters' do
    min_price = 100.0
    max_price = 1000.0
    response = service.get_products(quantity: 2, price_min: min_price, price_max: max_price)
    response['data'].each do |p|
      expect(p['price']).to be >= min_price
      expect(p['price']).to be <= max_price
    end
  end
end
