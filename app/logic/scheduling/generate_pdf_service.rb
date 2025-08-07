# frozen_string_literal: true

module Scheduling
  class GeneratePdfService
    #
    # NOTE:
    #   The original idea was to generate here a pdf file and send it via the email.
    #   I decided to stop on generating content only, because of the lack of time.
    #   Also, (on my humble opinion) it's a bit more flexible stop-point.
    #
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
