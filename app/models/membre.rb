class Membre < ApplicationRecord
  belongs_to :section
  has_one_attached :photo

  validates :nom, :role, presence: true
end
