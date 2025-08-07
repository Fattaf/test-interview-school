# frozen_string_literal: true

module TestHelpers
  module PdfHelper
    def pdf_content(rendered_pdf)
      PDF::Inspector::Text.analyze(rendered_pdf).strings.join(' ')
    end
  end
end
