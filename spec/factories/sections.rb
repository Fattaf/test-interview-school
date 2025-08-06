# frozen_string_literal: true

FactoryBot.define do
  factory :section do
    association :teacher
    association :subject
    association :classroom
    start_time  { '08:00' }
    end_time    { '08:50' }
    day_of_week { Section::WORKING_DAYS.sample }
  end
end
