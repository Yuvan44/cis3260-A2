require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module WebDropDead
  class Application < Rails::Application
    config.load_defaults 8.1
    config.autoload_lib(ignore: %w[assets tasks drop_dead])
    config.time_zone = "Eastern Time (US & Canada)"
  end
end
