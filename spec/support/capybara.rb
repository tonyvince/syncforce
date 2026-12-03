# Capybara 3.40 resets Chrome with Storage.clearDataForOrigin(origin: '*'), which current
# Chrome rejects ("* is not a valid URL"). Clear cookies with a command Chrome still accepts.
# Remove once Capybara ships a fix.
require 'capybara/selenium/driver'
require 'capybara/selenium/driver_specializations/chrome_driver'

module ChromeWildcardResetFix
  def execute_cdp(cmd, **params)
    return super unless cmd == 'Storage.clearDataForOrigin' && params[:origin] == '*'

    super('Storage.clearCookies')
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeWildcardResetFix)

RSpec.configure do |config|
  config.before(:each, type: :system) do
    driven_by :rack_test
  end

  config.before(:each, type: :system, js: true) do
    driven_by :selenium_chrome_headless
  end
end
