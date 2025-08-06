# frozen_string_literal: true

class Teacher < ApplicationRecord
  include HasEmails

  has_many :sections, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true
  validates :email, uniqueness: true
  validates :email, format: { with: EMAIL_REGEX }
end
