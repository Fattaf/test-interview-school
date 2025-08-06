# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Classroom, type: :model do
  subject { build_stubbed(:classroom) }

  describe 'relations' do
    it { is_expected.to have_many(:sections).dependent(:destroy) }
  end

  describe 'validations' do
    it { is_expected.to validate_presence_of(:name) }
  end

  describe 'factory' do
    subject { build(:classroom) }

    it { is_expected.to be_valid }
  end
end
