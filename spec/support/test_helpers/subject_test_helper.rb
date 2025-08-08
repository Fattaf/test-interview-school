# frozen_string_literal: true

module TestHelpers
  module SubjectTestHelper
    def error_free_subject
      subject
    rescue StandardError
      nil
    end
  end
end
