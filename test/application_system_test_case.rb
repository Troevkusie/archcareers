require "test_helper"

# Capybara 3.40.0 clears storage with origin "*", which Chrome 158+ rejects.
# Remove once Capybara ships a fix.
module IgnoreChromeWildcardStorageClear
  def execute_cdp(cmd, **args)
    super
  rescue Selenium::WebDriver::Error::InvalidArgumentError
    raise unless cmd == "Storage.clearDataForOrigin"
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(IgnoreChromeWildcardStorageClear)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
