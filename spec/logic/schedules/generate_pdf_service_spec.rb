# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Schedules::GeneratePdfService do
  subject          { described_class.generate_pdf(student:) }

  let(:student)    { create(:student, name: 'John Doe') }

  let(:section_a)  { create(:section, day_of_week: 'Monday', start_time: '09:00', end_time: '10:00') }
  let(:section_b)  { create(:section, day_of_week: 'Tuesday', start_time: '09:00', end_time: '10:00') }

  let(:schedule_a) { create(:schedule, student:, section: section_a) }
  let(:schedule_b) { create(:schedule, student:, section: section_b) }

  before do
    schedule_a
    schedule_b
  end

  describe '#call' do
    let(:content) { pdf_content(subject) }

    context 'when student has schedules' do
      let(:presenter_class) { Schedules::PdfGeneration::ScheduleListPresenter }
      let(:template_class)  { Schedules::PdfGeneration::PdfTemplate }
      let(:presenter)       { spy(presenter_class) }
      let(:template)        { spy(template_class) }

      it 'uses presenter' do
        allow(presenter_class).to receive(:new).and_return(presenter)
        subject
        expect(presenter_class).to have_received(:new).with(schedule_list: [schedule_a, schedule_b], student:)
      end

      it 'uses template' do
        allow(template_class).to receive(:new).and_return(template)
        subject
        expect(template_class).to have_received(:new).with(presenter_list: kind_of(presenter_class))
        expect(template).to have_received(:generate)
      end

      it 'renders first schedule' do
        expect(content).to include(section_a.day_of_week)
        expect(content).to include(section_a.start_time.strftime('%H:%M'))
        expect(content).to include(section_a.end_time.strftime('%H:%M'))
        expect(content).to include(schedule_a.section.subject.name)
        expect(content).to include(schedule_a.section.subject.description)
        expect(content).to include(schedule_a.section.classroom.name)
        expect(content).to include(schedule_a.section.teacher.name)
      end

      it 'renders second schedule' do
        expect(content).to include(section_b.day_of_week)
        expect(content).to include(section_b.start_time.strftime('%H:%M'))
        expect(content).to include(section_b.end_time.strftime('%H:%M'))
        expect(content).to include(schedule_b.section.subject.name)
        expect(content).to include(schedule_b.section.subject.description)
        expect(content).to include(schedule_b.section.classroom.name)
        expect(content).to include(schedule_b.section.teacher.name)
      end
    end

    context 'when student has no schedules' do
      let(:schedule_a) { nil }
      let(:schedule_b) { nil }

      it 'returns an empty pdf' do
        expect(content).to include(Schedules::PdfGeneration::PdfTemplate::DEFAULT_NO_DATA_MESSAGE)
      end
    end
  end
end
