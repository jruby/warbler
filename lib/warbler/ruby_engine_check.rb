# Warbler packages a JRuby runtime and JRuby-platform gems. Building an
# archive with another Ruby can resolve the wrong platform variants.
unless RUBY_ENGINE == "jruby"
  warn "WARNING: Warbler is supported only when run with JRuby. " \
       "Packaging with #{RUBY_ENGINE} may select incompatible gems and is unsupported."
end
