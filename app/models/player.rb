class Player < ApplicationRecord
  has_many :wins,   class_name: "Match", foreign_key: :winner_id, dependent: :restrict_with_error
  has_many :losses, class_name: "Match", foreign_key: :loser_id,  dependent: :restrict_with_error

  validates :name, presence: true, length: { maximum: 50 }, uniqueness: { case_sensitive: false }

  scope :ranked, -> { order(wins_count: :desc, losses_count: :asc, name: :asc) }

  def matches_exist?
    Match.where("winner_id = ? OR loser_id = ?", id, id).exists?
  end
end