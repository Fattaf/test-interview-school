# frozen_string_literal: true

class Subject < ApplicationRecord
  has_many :sections, dependent: :destroy

  validates :name, presence: true
end
