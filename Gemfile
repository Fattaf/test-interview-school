# frozen_string_literal: true

source 'https://rubygems.org'

ruby '3.2.0'

gem 'pg'
gem 'puma', '>= 5.0'
gem 'rails', '~> 7.1.5', '>= 7.1.5.1'

# Build JSON APIs with ease [https://github.com/rails/jbuilder]
# gem "jbuilder"

# Use Redis adapter to run Action Cable in production
# gem "redis", ">= 4.0.1"

# Use Kredis to get higher-level data types in Redis [https://github.com/rails/kredis]
# gem "kredis"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[windows jruby]

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
# gem "image_processing", "~> 1.2"

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin Ajax possible
# gem "rack-cors"

group :development, :test do
  gem 'pry-byebug', '~> 3.10', require: false
end

group :development do
  gem 'brakeman', '~> 6.1'
  gem 'rubocop', '~> 1.59'
  gem 'rubocop-performance', '~> 1.19'
  gem 'rubocop-rails', '~> 2.19'
  gem 'rubocop-rake', '~> 0.6'
  gem 'rubocop-rspec', '~> 2.23'
  gem 'rubocop-thread_safety', '~> 0.5'
end

group :test do
  gem 'factory_bot_rails', '~> 6.4'
  gem 'rspec-rails', '~> 6.1.3'
  gem 'shoulda-matchers', '~> 6.2'
  gem 'simplecov', require: false
end
