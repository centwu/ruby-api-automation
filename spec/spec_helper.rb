require 'rspec'
require 'httparty'
require 'dotenv/load'
require 'json'

RSpec.configure do |config|
  config.color = true
  config.formatter = :documentation
  config.example_status_persistence_file_path = "spec/examples.txt"
end

BASE_URL = ENV['BASE_URL'] || 'https://fakerapi.it/api'
API_VERSION = ENV['API_VERSION'] || 'v2'
DEFAULT_LOCALE = 'en_US'
DEFAULT_QUANTITY = 10
