# frozen_string_literal: true

module EndpointMetrics
  class EndpointStat
    attr_reader :endpoint, :request_count, :average_latency_ms, :max_latency_ms,
                :average_queue_time_ms, :max_queue_time_ms

    def initialize(endpoint:, request_count:, average_latency_ms:, max_latency_ms:, average_queue_time_ms:, max_queue_time_ms:)
      @endpoint = endpoint
      @request_count = request_count
      @average_latency_ms = average_latency_ms
      @max_latency_ms = max_latency_ms
      @average_queue_time_ms = average_queue_time_ms
      @max_queue_time_ms = max_queue_time_ms
    end
  end
end
