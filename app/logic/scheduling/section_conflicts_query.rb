# frozen_string_literal: true

module Scheduling
  class SectionConflictsQuery
    def self.section_conflicts?(args)
      new(**args).call
    end

    def initialize(student:, section:)
      @student = student
      @section = section
    end

    def call
      Section
        .joins(:schedules)
        .where(schedules: { student_id: student.id })
        .where(day_of_week: section.day_of_week)
        .where(
          '(start_time <= ? AND end_time >= ?) OR (start_time <= ? AND end_time >= ?)',
          section.end_time, section.start_time,
          section.start_time, section.end_time
        )
        .exists?
    end

    private

    attr_reader :student, :section
  end
end
