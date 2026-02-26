require "test_helper"

class MatchTest < ActiveSupport::TestCase
  self.use_transactional_tests = false

  teardown do
    Match.delete_all
    Player.delete_all
  end

  test "invalid when winner and loser are same" do
    p = Player.create!(name: "P1")
    m = Match.new(winner: p, loser: p)
    assert_not m.valid?
    assert_includes m.errors.full_messages, "Winner and loser must be different players"
  end

  test "increments counters on create_commit and decrements on destroy_commit" do
    w = Player.create!(name: "Winner")
    l = Player.create!(name: "Loser")

    match = Match.create!(winner: w, loser: l)

    w.reload
    l.reload
    assert_equal 1, w.wins_count
    assert_equal 1, l.losses_count

    match.destroy!

    w.reload
    l.reload
    assert_equal 0, w.wins_count
    assert_equal 0, l.losses_count
  end
end