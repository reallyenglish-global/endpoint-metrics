# frozen_string_literal: true

module EndpointMetrics
  class Sampler
    def initialize(data_provider: default_provider)
      @data_provider = data_provider
    end

    def snapshot
      data = @data_provider.call
      endpoint_stats = Array(data[:endpoints]).map do |payload|
        EndpointMetrics::EndpointStat.new(
          endpoint: payload[:endpoint] || payload['endpoint'],
          request_count: payload[:request_count] || payload['request_count'],
          average_latency_ms: payload[:average_latency_ms] || payload['average_latency_ms'],
          max_latency_ms: payload[:max_latency_ms] || payload['max_latency_ms'],
          average_queue_time_ms: payload[:average_queue_time_ms] || payload['average_queue_time_ms'],
          max_queue_time_ms: payload[:max_queue_time_ms] || payload['max_queue_time_ms']
        )
      end
      Snapshot.new(endpoints: endpoint_stats)
    end

    private

    def default_provider
      lambda do
        if defined?(PerformanceMetricsCollector)
          snapshot = PerformanceMetricsCollector.latest_snapshot
          endpoints = snapshot && (snapshot[:endpoints] || snapshot['endpoints'])
          { endpoints: endpoints }
        else
          { endpoints: [] }
        end
      rescue StandardError
        { endpoints: [] }
      end
    end
  end
end
