# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Scheduling::PdfGeneration::ScheduleListPresenter do
  let(:presenter)     { described_class.new(schedule_list:, student:) }

  let(:section_a)     { create(:section, day_of_week: :monday, start_time: '09:00', end_time: '10:30') }
  let(:section_b)     { create(:section, day_of_week: :tuesday, start_time: '11:00', end_time: '12:30') }

  let(:schedule_a)    { create(:schedule, section: section_a) }
  let(:schedule_b)    { create(:schedule, section: section_b) }

  let(:student)       { create(:student, name: 'John Doe') }
  let(:schedule_list) { [schedule_a, schedule_b] }

  describe '#student_name' do
    subject { presenter.student_name }

    it { is_expected.to eq(student.name) }

    context 'when student is nil' do
      let(:student) { nil }

      it { is_expected.to be_nil }
    end
  end

  describe '#prepared_schedule_list' do
    subject { presenter.prepared_schedule_list }

    context 'when schedules is filled' do
      it { is_expected.to be_an(Array) }
      it { is_expected.to all(be_a(Scheduling::PdfGeneration::SchedulePresenter)) }
      it { is_expected.to have_attributes(size: 2) }
    end

    context 'when schedules is empty' do
      let(:schedule_list) { [] }

      it { is_expected.to be_an(Array) }
      it { is_expected.to be_empty }
    end

    context 'when schedules is nil' do
      let(:schedule_list) { nil }

      it { is_expected.to be_an(Array) }
      it { is_expected.to be_empty }
    end
  end
end
