require_relative '../spec_helper'
require_relative '../services/users_service'
require_relative '../models/user'

RSpec.describe UsersService do
  let(:service) { UsersService.new }

  it 'returns default number of users' do
    response = service.get_users
    expect(response['code']).to eq(200)
    expect(response['status']).to eq('OK')
    expect(response['data']).not_to be_empty

    user_data = response['data'].first
    user = User.new(user_data)
    expect(user.valid?).to be true
  end

  it 'supports _quantity parameter' do
    quantity = 3
    response = service.get_users(quantity: quantity)
    expect(response['data'].size).to eq(quantity)
  end

  it 'supports _locale parameter' do
    response = service.get_users(locale: 'ja_JP')
    expect(response['locale']).to eq('ja_JP')
  end

  it 'supports _seed parameter for deterministic results' do
    seed = 12345
    first = service.get_users(seed: seed)
    second = service.get_users(seed: seed)
    expect(first['data']).to eq(second['data'])
  end

  it 'supports optional _gender parameter' do
  quantity = 5
  response = service.get_users(quantity: quantity, gender: 'female')
  expect(response['data'].size).to eq(quantity)
  end

end
