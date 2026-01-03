# Endpoint Metrics

Reusable exporter that surfaces per-endpoint latency/queue stats gathered from `PerformanceMetricsCollector` (or any pluggable provider) in Prometheus text format.

## Installation

```ruby
# Gemfile
gem 'endpoint-metrics', git: 'https://github.com/reallyenglish-global/endpoint-metrics.git'
```

Then configure it (e.g., `config/initializers/endpoint_metrics.rb`):

```ruby
EndpointMetrics.configure do |config|
  config.metric_prefix = 'turtle'
end
```

Expose the Rack app:

```ruby
match '/endpoint-metrics', to: EndpointMetrics.rack_app, via: :get
```

By default the sampler calls `PerformanceMetricsCollector.latest_snapshot` and reads the `endpoints` array, so it mirrors the data already emitted via logs/Redis. Supply a custom provider when you want to feed the exporter from another source:

```ruby
provider = -> { { endpoints: [{ endpoint: 'jobs:sync', request_count: 12, average_latency_ms: 35.5 }] } }
EndpointMetrics.configure do |config|
  config.sampler = EndpointMetrics::Sampler.new(data_provider: provider)
end
```

## Metrics

For each endpoint in the snapshot, the exporter emits gauges such as:

- `turtle_endpoint_request_total{endpoint="GET api/v3/lessons#index"}`
- `turtle_endpoint_average_latency_ms{endpoint="GET api/v3/lessons#index"}`
- `turtle_endpoint_max_latency_ms{…}`
- `turtle_endpoint_average_queue_time_ms{…}`
- `turtle_endpoint_max_queue_time_ms{…}`

Scrape the endpoint with Prometheus or hook it to a custom metrics adapter so Kubernetes HPAs can scale based on individual endpoint saturation.

## Development

1. `bundle install`
2. `bundle exec rake spec`
