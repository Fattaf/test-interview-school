# frozen_string_literal: true

FactoryBot.define do
  factory :schedule do
    association :student
    association :section
  end
end
