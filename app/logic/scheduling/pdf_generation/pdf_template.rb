# frozen_string_literal: true

require 'prawn/table'

module Scheduling
  module PdfGeneration
    class PdfTemplate
      DEFAULT_NO_INFO_MESSAGE = 'N/A'
      DEFAULT_NO_DATA_MESSAGE = 'No schedules found for this student.'

      DEFAULT_COLORS          = %w[FFFFFF F0F0F0].freeze
      DEFAULT_TABLE_HEADERS   = %w[Day Subject Description Teacher Classroom Time].freeze

      def initialize(presenter_list:)
        @presenter_list = presenter_list
      end

      def generate
        add_header
        add_content

        render
      end

      private

      attr_reader :presenter_list

      delegate :render, to: :document

      def add_header
        document.text "Schedule for #{student_name}", size: 20, style: :bold
        document.move_down 20
      end

      def add_content
        add_no_schedules_message if schedule_list.empty?

        table_data = build_table_data
        render_table(table_data)
      end

      def build_table_data
        table_data = [DEFAULT_TABLE_HEADERS]

        schedule_list.each do |schedule|
          table_data << build_table_row(schedule)
        end

        table_data
      end

      def build_table_row(schedule_presenter)
        [
          schedule_presenter.time_line,
          schedule_presenter.subject_name,
          schedule_presenter.subject_description || DEFAULT_NO_INFO_MESSAGE,
          schedule_presenter.teacher_name,
          schedule_presenter.classroom_name
        ]
      end

      def render_table(table_data)
        document.table(table_data, header: true, width: document.bounds.width) do
          row(0).font_style = :bold
          columns(0..5).align = :left

          self.row_colors = DEFAULT_COLORS
          self.column_widths = [70, 100, 100, 90, 90, 90]
        end
      end

      def add_no_schedules_message
        document.text DEFAULT_NO_DATA_MESSAGE, size: 14
      end

      def student_name
        presenter_list.student_name || DEFAULT_NO_INFO_MESSAGE
      end

      def schedule_list
        @schedule_list ||= presenter_list.prepared_schedule_list
      end

      def document
        @document ||= Prawn::Document.new
      end
    end
  end
end
