# frozen_string_literal: true

require_relative 'lib/endpoint_metrics/version'

Gem::Specification.new do |spec|
  spec.name          = 'endpoint-metrics'
  spec.version       = EndpointMetrics::VERSION
  spec.authors       = ['Joey Wang']
  spec.email         = ['engineering@reallyenglish.com']

  spec.summary       = 'Expose HTTP endpoint latency/queue stats as Prometheus metrics'
  spec.description   = 'Wraps PerformanceMetricsCollector snapshots (or any provider) and renders per-endpoint latency/queue counters for Prometheus/HPAs.'
  spec.homepage      = 'https://github.com/reallyenglish-global/endpoint-metrics'
  spec.license       = 'MIT'

  spec.files         = Dir['lib/**/*.rb', 'README.md', 'LICENSE']
  spec.require_paths = ['lib']

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = spec.homepage

  spec.add_dependency 'rack', '>= 2.0'

  spec.add_development_dependency 'rake', '>= 13.0'
  spec.add_development_dependency 'rspec', '>= 3.12'
end
