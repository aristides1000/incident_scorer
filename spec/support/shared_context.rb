# frozen_string_literal: true

RSpec.shared_context 'with shipment incidents' do
  let(:incidents) do
    [
      { code: 'INC-1', severity: :high, claim_amount: '250.00' },
      { code: 'INC-2', severity: :low, claim_amount: '75.50' }
    ]
  end
end
