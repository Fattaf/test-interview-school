# frozen_string_literal: true

module Scheduling
  class CreateScheduleService
    include Scheduling::Helpers::ErrorsHelper

    def self.create_schedule(args)
      new(**args).call
    end

    def initialize(student:, section:)
      @student = student
      @section = section
    end

    #
    # NOTE:
    #  Possible overkill solution, but probably not a big one.
    #  Validation logic is done as a separate guard service is open to discussions.
    #
    def call
      raise_schedule_conflict_error(student.id, section.id) if schedule_has_conflicts?

      create_schedule!
    end

    private

    attr_reader :student, :section

    def schedule_has_conflicts?
      Scheduling::SectionConflictsQuery.section_conflicts?(student:, section:)
    end

    def create_schedule!
      Schedule.create!(student:, section:)
    end
  end
end
