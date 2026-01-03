# frozen_string_literal: true

module EndpointMetrics
  class Snapshot
    attr_reader :endpoints

    def initialize(endpoints: [])
      @endpoints = endpoints
    end

    def to_prometheus(metric_prefix: 'app')
      lines = []
      endpoints.each do |stat|
        next unless stat.endpoint

        label = %(endpoint="#{escape(stat.endpoint)}")
        append_metric(lines, metric_prefix, 'endpoint_request_total', 'Requests recorded for an endpoint in the latest window', stat.request_count, label)
        append_metric(lines, metric_prefix, 'endpoint_average_latency_ms', 'Average latency for the endpoint', stat.average_latency_ms, label)
        append_metric(lines, metric_prefix, 'endpoint_max_latency_ms', 'Max latency for the endpoint', stat.max_latency_ms, label)
        append_metric(lines, metric_prefix, 'endpoint_average_queue_time_ms', 'Average upstream queue time for the endpoint', stat.average_queue_time_ms, label)
        append_metric(lines, metric_prefix, 'endpoint_max_queue_time_ms', 'Max upstream queue time for the endpoint', stat.max_queue_time_ms, label)
      end
      lines << '' unless lines.empty?
      lines.join("\n")
    end

    private

    def escape(value)
      value.to_s.gsub('\\', '\\\\').gsub('"', '\\"')
    end

    def append_metric(lines, prefix, metric_name, help, value, label)
      return if value.nil?

      full_name = "#{prefix}_#{metric_name}"
      lines << "# HELP #{full_name} #{help}"
      lines << "# TYPE #{full_name} gauge"
      lines << %(#{full_name}{#{label}} #{value})
    end
  end
end
