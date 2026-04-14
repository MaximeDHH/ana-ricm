class Section < ApplicationRecord
  has_many :membres

  scope :actives,   -> { where(active: true).order(:numero) }
  scope :dissoutes, -> { where(active: false).order(:numero) }

  def statut_label = active? ? "Active" : "Dissoute"
end
