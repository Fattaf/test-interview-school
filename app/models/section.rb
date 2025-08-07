# frozen_string_literal: true

class Section < ApplicationRecord
  belongs_to :teacher
  belongs_to :subject
  belongs_to :classroom

  has_many :schedules, dependent: :destroy

  enum :day_of_week, {
    monday: 0,
    tuesday: 1,
    wednesday: 2,
    thursday: 3,
    friday: 4
  }

  validates :day_of_week, presence: true

  validates :start_time, presence: true
  validates :start_time, timeliness: { on_or_after: '07:30', type: :time }

  validates :end_time, presence: true
  validates :end_time, timeliness: { before: '22:00', type: :time }
  validates :end_time, comparison: { greater_than: :start_time }
end
