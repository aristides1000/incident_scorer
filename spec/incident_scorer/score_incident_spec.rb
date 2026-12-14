# frozen_string_literal: true

require 'spec_helper'

RSpec.describe IncidentScorer, '.score_incident' do
  include_context 'with shipment incidents'

  it 'maps incident severity symbol to its configured weight' do
    expect(described_class.score_incident(incident: incidents.first)).to eq(BigDecimal('7.0'))
  end
end
