# frozen_string_literal: true

module EndpointMetrics
  class Configuration
    attr_accessor :metric_prefix
    attr_writer :sampler, :exporter

    def initialize
      @metric_prefix = 'app'
    end

    def sampler
      @sampler ||= EndpointMetrics::Sampler.new
    end

    def exporter
      @exporter
    end
  end
end
