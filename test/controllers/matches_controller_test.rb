require "test_helper"

class MatchesControllerTest < ActionDispatch::IntegrationTest
  self.use_transactional_tests = false

  teardown do
    Match.delete_all
    Player.delete_all
  end

  test "GET /matches works" do
    get matches_path
    assert_response :success
  end

  test "POST /matches creates match and updates counters" do
    w = Player.create!(name: "Winner")
    l = Player.create!(name: "Loser")

    assert_difference("Match.count", 1) do
      post matches_path, params: { match: { winner_id: w.id, loser_id: l.id } }
    end
    assert_redirected_to matches_path

    w.reload
    l.reload
    assert_equal 1, w.wins_count
    assert_equal 1, l.losses_count
  end

  test "DELETE /matches deletes match and updates counters" do
    w = Player.create!(name: "Winner")
    l = Player.create!(name: "Loser")
    m = Match.create!(winner: w, loser: l)

    assert_difference("Match.count", -1) do
      delete match_path(m)
    end
    assert_redirected_to matches_path

    w.reload
    l.reload
    assert_equal 0, w.wins_count
    assert_equal 0, l.losses_count
  end
end