# frozen_string_literal: true

require 'bigdecimal'

# Scores shipment incidents and computes total claim exposure.
module IncidentScorer
  SEVERITY_WEIGHTS = {
    low: BigDecimal('1.0'),
    medium: BigDecimal('3.5'),
    high: BigDecimal('7.0'),
    critical: BigDecimal('10.0')
  }.freeze

  def self.score_incident(incident:)
    data = incident.respond_to?(:to_h) ? incident.to_h : {}
    severity = data.fetch(:severity, :low).to_s.downcase.to_sym
    SEVERITY_WEIGHTS.fetch(severity, BigDecimal('1.0'))
  end

  def self.total_exposure(incidents:)
    incidents.sum { |inc| BigDecimal(inc.fetch(:claim_amount, 0).to_s) }.round(2)
  end
end
