# frozen_string_literal: true

source 'https://rubygems.org'

ruby '3.2.0'

gem 'pg', '~> 1.6'
gem 'puma', '>= 5.0'
gem 'rails', '~> 7.1.5', '>= 7.1.5.1'

gem 'goldiloader', '~> 5.2'
gem 'prawn', '~> 2.4'
gem 'prawn-table', '~> 0.2'
gem 'validates_timeliness', '~> 7.1'

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[windows jruby]

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', require: false

group :development, :test do
  gem 'pry-byebug', '~> 3.10', require: false
end

group :development do
  gem 'brakeman', '~> 6.1'
  gem 'rubocop', '= 1.65', require: false
  gem 'rubocop-factory_bot', '~> 2.26.1', require: false
  gem 'rubocop-performance', '~> 1.21.1', require: false
  gem 'rubocop-rails', '~> 2.25', require: false
  gem 'rubocop-rspec', '~> 3.0.3', require: false
  gem 'rubocop-rspec_rails', '~> 2.30.0', require: false
  gem 'rubocop-thread_safety', '~> 0.5', require: false
end

group :test do
  gem 'factory_bot_rails', '~> 6.4'
  gem 'faker', '~> 3.2'
  gem 'pdf-inspector', '~> 1.3'
  gem 'rspec-rails', '~> 6.1.3', require: false
  gem 'shoulda-matchers', '~> 6.2'
  gem 'simplecov', require: false
end
