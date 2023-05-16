# frozen_string_literal: true

require 'rails_helper'
require 'capybara/cuprite'

# Normalize whitespaces to make tests more flexible to UI changes
Capybara.default_normalize_ws = true
# Set location for Capybara screenshots and other artifacts
Capybara.save_path = './tmp/capybara'

# Register driver
Capybara.register_driver(:better_cuprite) do |app|
  Capybara::Cuprite::Driver.new(
    app,
    **{
      window_size: [1200, 800],
      browser_options: {},
      process_timeout: 10, # Chrome startup wait time
      inspector: true, # Enable debugging
      # Run headful (with chrome open) by setting this env var to a falsey value
      headless: !ENV['HEADLESS'].in?(%w[n 0 no false])
    }
  )
end

# Configure Capybara to use :better_cuprite driver by default
Capybara.default_driver = Capybara.javascript_driver = :better_cuprite

RSpec.configure do |config|
  config.before(:each, type: :system) do
    driven_by(:better_cuprite)
  end
end
