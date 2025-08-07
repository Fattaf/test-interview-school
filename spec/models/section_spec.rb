# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Section, type: :model do
  subject { build_stubbed(:section) }

  describe 'relations' do
    it { is_expected.to belong_to(:teacher) }
    it { is_expected.to belong_to(:subject) }
    it { is_expected.to belong_to(:classroom) }
    it { is_expected.to have_many(:schedules).dependent(:destroy) }
  end

  describe 'validations' do
    it { is_expected.to validate_presence_of(:start_time) }

    it 'defines enum for day_of_week' do
      expect(subject)
        .to define_enum_for(:day_of_week)
        .with_values(monday: 0, tuesday: 1, wednesday: 2, thursday: 3, friday: 4)
    end

    it { is_expected.to validate_presence_of(:end_time) }
    it { is_expected.to validate_presence_of(:day_of_week) }

    context 'when validating start_time' do
      it { is_expected.to allow_value('07:30').for(:start_time) }
      it { is_expected.to allow_value('08:00').for(:start_time) }
      it { is_expected.to allow_value('15:30').for(:start_time) }
      it { is_expected.not_to allow_value('07:00').for(:start_time) }
      it { is_expected.not_to allow_value('07:29').for(:start_time) }
      it { is_expected.not_to allow_value('06:30').for(:start_time) }
    end

    context 'when validating end_time' do
      it { is_expected.to allow_value('08:50').for(:end_time) }
      it { is_expected.to allow_value('21:59').for(:end_time) }
      it { is_expected.to allow_value('16:20').for(:end_time) }
      it { is_expected.not_to allow_value('22:00').for(:end_time) }
      it { is_expected.not_to allow_value('22:30').for(:end_time) }
      it { is_expected.not_to allow_value('23:00').for(:end_time) }
    end

    context 'when validating time comparison' do
      subject { build_stubbed(:section, start_time: '08:00') }

      it { is_expected.to allow_value('08:01').for(:end_time) }
      it { is_expected.to allow_value('08:50').for(:end_time) }
      it { is_expected.to allow_value('10:00').for(:end_time) }
      it { is_expected.not_to allow_value('08:00').for(:end_time) }
      it { is_expected.not_to allow_value('07:59').for(:end_time) }
      it { is_expected.not_to allow_value('07:30').for(:end_time) }
    end
  end

  describe 'factory' do
    subject { build(:section) }

    it { is_expected.to be_valid }
  end
end
