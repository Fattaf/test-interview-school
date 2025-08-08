# frozen_string_literal: true

module Scheduling
  module_function

  #
  # NOTE:
  #   Probably a good for the close future idea to wrap logic services in a global context.
  #   To avoid confusion between models and business services.
  #   (The idea of wrapping models in a separate namespace may be a good idea in the future too).
  #
  def generate_pdf(student:)
    Scheduling::GeneratePdfService.generate_pdf(student:)
  end

  def create_schedule(student:, section:)
    Scheduling::CreateScheduleService.create_schedule(student:, section:)
  end
end
