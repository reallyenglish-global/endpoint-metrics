# frozen_string_literal: true

require_relative 'endpoint_metrics/version'
require_relative 'endpoint_metrics/configuration'
require_relative 'endpoint_metrics/endpoint_stat'
require_relative 'endpoint_metrics/snapshot'
require_relative 'endpoint_metrics/sampler'
require_relative 'endpoint_metrics/exporter'
require_relative 'endpoint_metrics/performance_collector_adapter'

module EndpointMetrics
  class << self
    def configure
      yield configuration
    end

    def configuration
      @configuration ||= Configuration.new
    end

    def rack_app
      configuration.exporter ||= Exporter.new(
        sampler: configuration.sampler,
        metric_prefix: configuration.metric_prefix
      )
    end

    def reset!
      @configuration = nil
    end
  end
end
