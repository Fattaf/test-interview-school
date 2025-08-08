# frozen_string_literal: true

module Scheduling
  module Helpers
    module ErrorsHelper
      def raise_schedule_conflict_error(student_id, section_id)
        raise Errors::ScheduleConflictError,
              "Schedule conflict detected for student #{student_id} and section #{section_id}"
      end
    end
  end
end
