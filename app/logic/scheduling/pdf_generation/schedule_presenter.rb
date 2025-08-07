# frozen_string_literal: true

module Scheduling
  module PdfGeneration
    class SchedulePresenter
      def initialize(schedule:)
        @schedule = schedule
      end

      delegate :name,        to: :teacher,   prefix: true, allow_nil: true
      delegate :name,        to: :classroom, prefix: true, allow_nil: true
      delegate :name,        to: :subject,   prefix: true, allow_nil: true
      delegate :description, to: :subject,   prefix: true, allow_nil: true

      def time_line
        return if section.blank?

        "#{day_of_week}, #{start_time} - #{end_time}"
      end

      private

      attr_reader :schedule

      delegate :section,                       to: :schedule, allow_nil: true
      delegate :classroom, :teacher, :subject, to: :section,  allow_nil: true

      def day_of_week
        section.day_of_week.capitalize
      end

      def start_time
        section.start_time.strftime('%H:%M')
      end

      def end_time
        section.end_time.strftime('%H:%M')
      end
    end
  end
end
