# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Scheduling::SectionConflictsQuery do
  subject { described_class.section_conflicts?(student:, section:) }

  let(:student) { create(:student) }
  let(:section) { create(:section, day_of_week: :monday, start_time: '10:00', end_time: '11:00') }

  describe '#conflicts?' do
    context 'when student has no existing schedules' do
      it { is_expected.to be false }
    end

    context 'when student has existing schedules on different days' do
      let(:other_section) { create(:section, day_of_week: :tuesday, start_time: '10:00', end_time: '11:00') }

      before { create(:schedule, student:, section: other_section) }

      it { is_expected.to be false }
    end

    context 'when student has existing schedules on same day but different times' do
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '08:00', end_time: '09:00') }

      before { create(:schedule, student:, section: other_section) }

      it { is_expected.to be false }
    end

    context 'when student has time slot on same day and time' do
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '10:00', end_time: '11:00') }

      before { create(:schedule, student:, section: other_section) }

      it { is_expected.to be true }
    end

    context 'when student has time slot on same day and overlapping end_time' do
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '09:30', end_time: '10:30') }

      before { create(:schedule, student:, section: other_section) }

      it { is_expected.to be true }
    end

    context 'when student has time slot on same day and overlapping start_time' do
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '10:30', end_time: '12:00') }

      before { create(:schedule, student:, section: other_section) }

      it { is_expected.to be true }
    end

    context 'when student has time slot that end_time ends right before start_time' do
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '11:00', end_time: '11:50') }

      before { create(:schedule, student:, section: other_section) }

      it { is_expected.to be true }
    end

    context 'when student has time slot that completely contains new section' do
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '09:00', end_time: '12:00') }

      before { create(:schedule, student:, section: other_section) }

      it { is_expected.to be true }
    end

    context 'when new section is completely contained by existing section' do
      let(:other_section) { create(:section, day_of_week: :monday, start_time: '10:10', end_time: '10:50') }

      before { create(:schedule, student:, section: other_section) }

      it { is_expected.to be true }
    end
  end
end
