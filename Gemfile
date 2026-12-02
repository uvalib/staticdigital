source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.4.13'

gem 'rails', '~> 8.1.4', '>= 8.1.4.1'
# Pinned explicitly to pick up the security fix
gem 'nokogiri', '>= 1.19.5'
# Asset pipeline (no longer included by default since Rails 7)
gem 'sprockets-rails'
# Use Puma as the app server
gem 'puma', '~> 7.0'
# Use SCSS for stylesheets (Dart Sass; replaces the deprecated libsass-based sass-rails)
gem 'dartsass-sprockets'
# Turbolinks makes navigating your web application faster. Read more: https://github.com/turbolinks/turbolinks
gem 'turbolinks', '~> 5'
# Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
gem 'jbuilder', '~> 2.13'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', require: false

group :development, :test do
  # Call 'debugger' anywhere in the code to stop execution and get a debugger console
  gem 'debug', platforms: [:mri, :windows], require: 'debug/prelude'
end

group :development do
  # Access an interactive console on exception pages or by calling 'console' anywhere in the code.
  gem 'web-console'
end

group :test do
  # Adds support for Capybara system testing and selenium driver
  gem 'capybara'
  gem 'selenium-webdriver'
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: [:windows, :jruby]
