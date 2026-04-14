class Actualite < ApplicationRecord
  validates :titre, :contenu, :date_publication, presence: true

  scope :publiees, -> { where(publie: true) }
  scope :recentes, -> { order(date_publication: :desc) }

  def resume(n = 200) = contenu.truncate(n)
end
