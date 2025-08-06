# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Schedule, type: :model do
  subject { build_stubbed(:schedule) }

  describe 'relations' do
    it { is_expected.to belong_to(:student) }
    it { is_expected.to belong_to(:section) }
  end

  describe 'factory' do
    subject { build(:schedule) }

    it { is_expected.to be_valid }
  end
end
