# frozen_string_literal: true

require 'spec_helper'

RSpec.describe EndpointMetrics::Exporter do
  describe '#call' do
    it 'renders per-endpoint gauges' do
      endpoints = [
        EndpointMetrics::EndpointStat.new(
          endpoint: 'GET api/v3/courses#index',
          request_count: 10,
          average_latency_ms: 42.5,
          max_latency_ms: 120.0,
          average_queue_time_ms: 3.2,
          max_queue_time_ms: 10.1
        ),
        EndpointMetrics::EndpointStat.new(
          endpoint: 'POST api/v3/courses#create',
          request_count: 1,
          average_latency_ms: 100.0,
          max_latency_ms: 100.0,
          average_queue_time_ms: nil,
          max_queue_time_ms: nil
        )
      ]
      snapshot = EndpointMetrics::Snapshot.new(endpoints: endpoints)
      sampler = instance_double(EndpointMetrics::Sampler, snapshot: snapshot)
      exporter = described_class.new(sampler: sampler, metric_prefix: 'testapp')

      status, headers, body = exporter.call({})

      expect(status).to eq(200)
      expect(headers['Content-Type']).to eq('text/plain; version=0.0.4')
      payload = body.join
      expect(payload).to include('testapp_endpoint_request_total{endpoint="GET api/v3/courses#index"} 10')
      expect(payload).to include('testapp_endpoint_average_latency_ms{endpoint="POST api/v3/courses#create"} 100.0')
    end
  end
end
