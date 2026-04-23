source "https://rubygems.org"

gem "rails", "~> 8.0.2"
gem "propshaft"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"
gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false
gem "tzinfo-data", platforms: %i[ windows jruby ]

# ✨ Add Devise and Tailwind CSS
gem "devise"
gem "tailwindcss-rails"
gem "warden"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false

  # ✅ Add RSpec
  gem "rspec-rails", "~> 8.0"
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
  gem "webdrivers"   # ✅ add this
end
gem "image_processing", "~> 1.2"
gem "mini_magick"

group :development do
  gem "letter_opener"
end



gem "rubocop", "~> 1.77", group: :development
