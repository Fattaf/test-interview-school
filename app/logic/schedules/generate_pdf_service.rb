# frozen_string_literal: true

module Schedules
  class GeneratePdfService
    def self.generate_pdf(args)
      new(**args).call
    end

    def initialize(student:)
      @student = student
    end

    def call
      schedules = fetch_schedules
      presenter = build_presenter(schedules)

      generate_pdf(presenter)
    end

    private

    attr_reader :student

    #
    # FIXME: ordering by day_of_week will not do the work properly!
    #
    def fetch_schedules
      student.schedules
             .includes(section: %i[subject teacher classroom])
             .joins(:section).order('sections.day_of_week, sections.start_time')
    end

    def build_presenter(schedule_list)
      PdfGeneration::ScheduleListPresenter.new(schedule_list:, student:)
    end

    def build_template(presenter_list)
      PdfGeneration::PdfTemplate.new(presenter_list:)
    end

    def generate_pdf(presenter_list)
      build_template(presenter_list).generate
    end
  end
end
