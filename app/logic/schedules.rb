# frozen_string_literal: true

module Schedules
  extend self

  delegate :generate_pdf, to: Schedules::GeneratePdfService
end
