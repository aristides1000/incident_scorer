# frozen_string_literal: true

require 'spec_helper'

RSpec.describe IncidentScorer, '.total_exposure' do
  include_context 'with shipment incidents'

  it 'sums claim amounts across incidents using BigDecimal' do
    expect(described_class.total_exposure(incidents: incidents)).to eq(BigDecimal('325.50'))
  end
end
