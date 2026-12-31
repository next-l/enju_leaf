source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.1.4"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft"
# Use postgresql as the database for Active Record
gem "pg", "~> 1.1"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"
# Bundle and transpile JavaScript [https://github.com/rails/jsbundling-rails]
gem "jsbundling-rails"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"
# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"
# Bundle and process CSS [https://github.com/rails/cssbundling-rails]
gem "cssbundling-rails"
# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Use the database-backed adapters for Rails.cache, Active Job, and Action Cable
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem "kamal", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
gem "image_processing", "~> 2.3"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # Audits gems for known security defects (use config/bundler-audit.yml to ignore issues)
  # gem "bundler-audit", require: false

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", require: false
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem "capybara", github: "teamcapybara/capybara", ref: "d9ae2d5b49aa0849205a86d2ac104cc4126e42c5"
  gem "selenium-webdriver"
end

gem 'devise'
gem 'pundit'
gem 'sunspot_rails', '~> 2.7'
gem 'acts_as_list'
gem 'kaminari'
gem 'strip_attributes'
gem 'statesman', '~> 13.1'
gem 'friendly_id'
gem 'globalize'
gem 'globalize-accessors'
gem 'date_validator'
gem 'lisbn'
gem 'library_stdnums'
gem 'geocoder'
gem 'awesome_nested_set'
gem 'dotenv-rails'
gem 'cocoon'
gem 'addressable'
gem 'progress_bar'
gem 'rails_autolink'
gem 'commonmarker'
gem 'mission_control-jobs'
gem 'acts-as-taggable-on'
gem 'resync' # , github: 'nabeta/resync', branch: 'add-datetime'
gem 'pretender'
gem 'caxlsx'
gem 'caxlsx_rails'
gem 'rails-i18n', '~> 8.1'
gem 'sitemap_generator'
gem 'rss'
gem 'rdf-turtle', require: 'rdf/turtle'
gem 'rdf-vocab', require: 'rdf/vocab'
gem 'oai'
gem 'active_storage_validations'
gem 'faraday-multipart'
gem 'nkf'
gem 'benchmark'
gem 'icalendar'
gem "ruby-vips"
gem "json", "~> 3.1"

group :development, :test do
  gem 'annotaterb'
  gem 'database_consistency'
  gem 'rspec-rails'
  gem 'vcr'
  gem 'webmock'
  gem 'factory_bot_rails'
  gem 'rails-controller-testing'
  gem 'simplecov'
  gem 'parallel_tests'
  gem 'rspec_junit_formatter', require: false
  gem 'ruby-lsp', '~> 0.26', require: false
end
