# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Scheduling::PdfGeneration::PdfTemplate do
  let(:section_a)     { create(:section, day_of_week: :monday, start_time: '09:00', end_time: '10:30') }
  let(:section_b)     { create(:section, day_of_week: :tuesday, start_time: '11:00', end_time: '12:30') }

  let(:schedule_a)    { create(:schedule, section: section_a) }
  let(:schedule_b)    { create(:schedule, section: section_b) }

  let(:schedule_list) { [schedule_a, schedule_b] }
  let(:student)       { create(:student, name: 'John Doe') }

  describe '#generate' do
    subject { pdf_content(generated_pdf) }

    let(:generated_pdf)  { described_class.new(presenter_list:).generate }
    let(:presenter_list) { Scheduling::PdfGeneration::ScheduleListPresenter.new(schedule_list:, student:) }

    context 'when fulfilled presenter_list passed' do
      it 'adds headers' do
        expect(subject).to include("Schedule for #{student.name}")
      end

      it 'includes table headers' do
        expect(subject).to include(described_class::DEFAULT_TABLE_HEADERS.join(' '))
      end

      it 'includes schedule data for first section' do
        expect(subject).to include(section_a.day_of_week.capitalize)
        expect(subject).to include(section_a.start_time.strftime('%H:%M'))
        expect(subject).to include(section_a.end_time.strftime('%H:%M'))
        expect(subject).to include(schedule_a.section.subject.name)
        expect(subject).to include(schedule_a.section.subject.description)
        expect(subject).to include(schedule_a.section.classroom.name)
        expect(subject).to include(schedule_a.section.teacher.name)
      end

      it 'includes schedule data for second section' do
        expect(subject).to include(section_b.day_of_week.capitalize)
        expect(subject).to include(section_b.start_time.strftime('%H:%M'))
        expect(subject).to include(section_b.end_time.strftime('%H:%M'))
        expect(subject).to include(schedule_b.section.subject.name)
        expect(subject).to include(schedule_b.section.subject.description)
        expect(subject).to include(schedule_b.section.classroom.name)
        expect(subject).to include(schedule_b.section.teacher.name)
      end
    end

    context 'when empty presenter_list passed' do
      let(:schedule_list) { [] }

      it 'adds no data message' do
        expect(subject).to include('No schedules found for this student.')
      end
    end

    context 'when presenter_list is nil' do
      let(:schedule_list) { nil }

      it 'adds no data message' do
        expect(subject).to include('No schedules found for this student.')
      end
    end

    context 'when student name is nil' do
      let(:student) { nil }

      it 'adds headers' do
        expect(subject).to include('Schedule for N/A')
      end
    end
  end
end
