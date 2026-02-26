class Match < ApplicationRecord
  belongs_to :winner, class_name: "Player"
  belongs_to :loser,  class_name: "Player"

  validate :winner_and_loser_must_be_different

  after_create_commit  :increment_player_counters
  after_destroy_commit :decrement_player_counters

  private

  def winner_and_loser_must_be_different
    return if winner_id.blank? || loser_id.blank?
    errors.add(:base, "Winner and loser must be different players") if winner_id == loser_id
  end

  def increment_player_counters
    Player.update_counters(winner_id, wins_count: 1)
    Player.update_counters(loser_id,  losses_count: 1)
  end

  def decrement_player_counters
    Player.update_counters(winner_id, wins_count: -1)
    Player.update_counters(loser_id,  losses_count: -1)
  end
end