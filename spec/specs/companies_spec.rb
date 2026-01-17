require_relative '../spec_helper'
require_relative '../services/companies_service'
require_relative '../models/company'

RSpec.describe CompaniesService do
  let(:service) { CompaniesService.new }

  it 'returns default number of companies with full nested structure' do
    response = service.get_companies
    expect(response['code']).to eq(200)
    expect(response['status']).to eq('OK')
    expect(response['data']).not_to be_empty

    company_data = response['data'].first
    company = Company.new(company_data)

    expect(company.valid?).to be true
    expect(company.addresses).not_to be_empty
    expect(company.contact).not_to be_nil
    expect(company.contact.address).not_to be_nil
  end

  it 'supports _quantity parameter' do
    quantity = 3
    response = service.get_companies(quantity: quantity)
    expect(response['data'].size).to eq(quantity)
  end

  it 'supports _locale parameter' do
    response = service.get_companies(locale: 'fr_FR')
    expect(response['locale']).to eq('fr_FR')
  end

  it 'supports _seed parameter for deterministic results' do
    seed = 12345
    first = service.get_companies(seed: seed)
    second = service.get_companies(seed: seed)
    expect(first['data']).to eq(second['data'])
  end
end
