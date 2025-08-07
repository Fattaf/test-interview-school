# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Scheduling::PdfGeneration::SchedulePresenter do
  let(:presenter)         { described_class.new(schedule:) }

  let(:connected_teacher) { connected_section.teacher }
  let(:connected_room)    { connected_section.classroom }
  let(:connected_subject) { connected_section.subject }

  let(:connected_section) { create(:section, day_of_week: :monday, start_time: '09:00', end_time: '10:30') }
  let(:schedule)          { create(:schedule, section: connected_section) }

  describe '#subject_name' do
    subject { presenter.subject_name }

    it { is_expected.to eq(connected_subject.name) }

    context 'when schedule is blank' do
      let(:schedule) { nil }

      it { is_expected.to be_nil }
    end
  end

  describe '#subject_description' do
    subject { presenter.subject_description }

    it { is_expected.to eq(connected_subject.description) }

    context 'when schedule is blank' do
      let(:schedule) { nil }

      it { is_expected.to be_nil }
    end
  end

  describe '#teacher_name' do
    subject { presenter.teacher_name }

    it { is_expected.to eq(connected_teacher.name) }

    context 'when schedule is blank' do
      let(:schedule) { nil }

      it { is_expected.to be_nil }
    end
  end

  describe '#classroom_name' do
    subject { presenter.classroom_name }

    it { is_expected.to eq(connected_room.name) }

    context 'when schedule is blank' do
      let(:schedule) { nil }

      it { is_expected.to be_nil }
    end
  end

  describe '#time_line' do
    subject { presenter.time_line }

    let(:expected) do
      "#{connected_section.day_of_week.capitalize}, " \
        "#{connected_section.start_time.strftime('%H:%M')} - " \
        "#{connected_section.end_time.strftime('%H:%M')}"
    end

    it { expect(subject).to eq(expected) }

    context 'when schedule is blank' do
      let(:schedule) { nil }

      it { is_expected.to be_nil }
    end
  end
end
