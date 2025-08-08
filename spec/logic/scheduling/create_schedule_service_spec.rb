# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Scheduling::CreateScheduleService do
  subject { described_class.create_schedule(student:, section:) }

  let(:student) { create(:student) }
  let(:section) { create(:section, day_of_week: :monday, start_time: '10:00', end_time: '11:00') }

  describe '#call' do
    context 'when there are no conflicts' do
      before do
        allow(Scheduling::SectionConflictsQuery).to receive(:section_conflicts?).and_return(false)
      end

      it 'creates a new schedule' do
        expect { subject }.to change(Schedule, :count).by(1)
      end

      it 'returns the created schedule' do
        expect(subject).to have_attributes(student:, section:)
      end
    end

    context 'when there are exact overlapping time slot' do
      let(:error_message) { "Schedule conflict detected for student #{student.id} and section #{section.id}" }

      before { create(:schedule, student:, section:) }

      it 'does not create a schedule' do
        expect { error_free_subject }.not_to change(Schedule, :count)
      end

      it 'raises a ScheduleConflictError' do
        expect { subject }.to raise_error(Errors::ScheduleConflictError, error_message)
      end
    end

    context 'when there are start_time overlapping' do
      let(:error_message) { "Schedule conflict detected for student #{student.id} and section #{section.id}" }
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '10:59', end_time: '11:50') }

      before { create(:schedule, student:, section: other_section) }

      it 'does not create a schedule' do
        expect { error_free_subject }.not_to change(Schedule, :count)
      end

      it 'raises a ScheduleConflictError' do
        expect { subject }.to raise_error(Errors::ScheduleConflictError, error_message)
      end
    end

    context 'when there are end_time overlapping' do
      let(:error_message) { "Schedule conflict detected for student #{student.id} and section #{section.id}" }
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '09:00', end_time: '10:01') }

      before { create(:schedule, student:, section: other_section) }

      it 'does not create a schedule' do
        expect { error_free_subject }.not_to change(Schedule, :count)
      end

      it 'raises a ScheduleConflictError' do
        expect { subject }.to raise_error(Errors::ScheduleConflictError, error_message)
      end
    end
  end
end
