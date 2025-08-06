# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Teacher, type: :model do
  subject { build(:teacher) }

  describe 'relations' do
    subject { build_stubbed(:teacher) }

    it { is_expected.to have_many(:sections).dependent(:destroy) }
  end

  describe 'validations' do
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email) }

    context 'when validating email format' do
      it { is_expected.to allow_value('test@example.com').for(:email) }
      it { is_expected.to allow_value('user.name@example.org').for(:email) }
      it { is_expected.to allow_value('test+tag@example.co.uk').for(:email) }
      it { is_expected.not_to allow_value('invalid-email').for(:email) }
      it { is_expected.not_to allow_value('test@').for(:email) }
      it { is_expected.not_to allow_value('@example.com').for(:email) }
      it { is_expected.not_to allow_value('test.example.com').for(:email) }
      it { is_expected.not_to allow_value('').for(:email) }
      it { is_expected.not_to allow_value(nil).for(:email) }
    end
  end

  describe 'factory' do
    it { is_expected.to be_valid }
  end
end
