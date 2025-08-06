# frozen_string_literal: true

FactoryBot.define do
  factory :classroom do
    name     { "Room #{Faker::Number.number(digits: 3)}" }
    building { Faker::Educator.campus }
  end
end
