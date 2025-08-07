# frozen_string_literal: true

module Scheduling
  module PdfGeneration
    class ScheduleListPresenter
      DEFAULT_EMPTY_LIST = [].freeze

      def initialize(schedule_list:, student:)
        @schedule_list = schedule_list
        @student       = student
      end

      def prepared_schedule_list
        schedule_list&.map { |schedule| object_presenter(schedule) } || DEFAULT_EMPTY_LIST
      end

      delegate :name, to: :student, prefix: true, allow_nil: true

      private

      attr_reader :schedule_list, :student

      def object_presenter(schedule)
        SchedulePresenter.new(schedule:)
      end
    end
  end
end
