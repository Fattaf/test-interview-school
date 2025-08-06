# frozen_string_literal: true

class Student < ApplicationRecord
  include HasEmails

  has_many :schedules, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true
  validates :email, uniqueness: true
  validates :email, format: { with: EMAIL_REGEX }
end
