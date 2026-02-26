require "test_helper"

class LeaderboardTest < ActionDispatch::IntegrationTest
  test "leaderboard loads and orders by wins" do
    p1 = Player.create!(name: "P1", wins_count: 1, losses_count: 0)
    p2 = Player.create!(name: "P2", wins_count: 3, losses_count: 2)

    get root_path
    assert_response :success

    # Basic ordering check via model ordering
    assert_equal [p2, p1], Player.ranked.to_a
  end
end