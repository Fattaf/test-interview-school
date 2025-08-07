# frozen_string_literal: true

module Scheduling
  module_function

  #
  # NOTE:
  #   Probably a good for the close future idea to wrap logic services in a global context.
  #   To avoid confusion between models and business services.
  #
  def generate_pdf(student:)
    Scheduling::GeneratePdfService.generate_pdf(student:)
  end
end
