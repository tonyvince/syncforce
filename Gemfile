source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby file: ".ruby-version"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false
# Delayed Job for background processing
gem "delayed_job_active_record", "~> 4.1"
# Easy and secure configuration
gem "figaro", "~> 1.3"
# Encapsulate business logic using Interactor design pattern
gem "interactor", "~> 3.2"
# pagination using pagy
gem "pagy", "~> 3.5"
# Use Puma as the app server
gem "puma", ">= 7.0"
# Salesforce ruby client
gem "restforce", "~> 8.0"
gem "rails", "~> 8.1.4"
# Asset pipeline (Rails 8 default)
gem "propshaft"
# Use sqlite3 as the database for Active Record
gem "sqlite3", ">= 2.1"
# Hotwire's SPA-like page accelerator (Rails 8 default)
gem "turbo-rails"
# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[windows jruby]
# JavaScript with ESM import maps (Rails 8 default)
gem "importmap-rails"
# Hotwire's modest JavaScript framework (Rails 8 default)
gem "stimulus-rails"

group :development, :test do
  # Audits gems for known security defects (use config/bundler-audit.yml to ignore issues)
  gem "bundler-audit", require: false
  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", require: false
  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", require: false
  # Adds pay fro debugging.
  gem "pry-rails", ">= 0.3.9"
  # rspec for testing
  gem "rspec-rails", "~> 8.0"
end

group :test do
  # Adds support for Capybara system testing and selenium driver
  gem "capybara", "~> 3.40"
  # Use factory bot for fixtures
  gem "factory_bot_rails", "~> 6.5"
  gem "rspec_junit_formatter", "~> 0.6"
  # Selenium Manager (built in since 4.11) downloads the matching chromedriver
  gem "selenium-webdriver", "~> 4.11"
end

group :development do
  gem "listen", "~> 3.9"
end
