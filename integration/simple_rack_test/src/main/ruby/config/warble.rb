require 'jruby/rack/version'

Warbler::Config.new do |config|
  config.autodeploy_dir = "../../../target"
  config.jar_name = "simple_rack_test-1.0"
  config.bundler = false
  # jruby-rack 1.2 vendors rack 2.2 inside its jar; 1.3+ instead depends on the rack gem, which must be packaged
  config.gems << Gem::Dependency.new("rack") if JRuby::Rack::VERSION >= '1.3'
end
