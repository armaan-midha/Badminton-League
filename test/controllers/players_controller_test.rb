require "test_helper"

class PlayersControllerTest < ActionDispatch::IntegrationTest
  self.use_transactional_tests = false

  teardown do
    Match.delete_all
    Player.delete_all
  end

  test "GET /players works" do
    get players_path
    assert_response :success
  end

  test "POST /players creates player" do
    assert_difference("Player.count", 1) do
      post players_path, params: { player: { name: "New Player" } }
    end
    assert_redirected_to players_path
  end

  test "DELETE /players deletes player when no matches" do
    p = Player.create!(name: "Solo")
    assert_difference("Player.count", -1) do
      delete player_path(p)
    end
    assert_redirected_to players_path
  end

  test "DELETE /players redirects with warning when matches exist" do
    w = Player.create!(name: "W")
    l = Player.create!(name: "L")
    Match.create!(winner: w, loser: l)

    delete player_path(w)
    assert_redirected_to players_path(force_delete_player_id: w.id)
  end

  test "DELETE /players/:id/force_destroy deletes player and related matches" do
    w = Player.create!(name: "W")
    l = Player.create!(name: "L")
    m = Match.create!(winner: w, loser: l)

    assert_difference("Player.count", -1) do
      assert_difference("Match.count", -1) do
        delete force_destroy_player_path(w)
      end
    end

    l.reload
    # deleting match should decrement counters via callbacks
    assert_equal 0, l.losses_count
  end
end