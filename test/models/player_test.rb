require "test_helper"

class PlayerTest < ActiveSupport::TestCase
  test "valid with name" do
    p = Player.new(name: "Armaan")
    assert p.valid?
  end

  test "invalid without name" do
    p = Player.new(name: "")
    assert_not p.valid?
    assert_includes p.errors[:name], "can't be blank"
  end

  test "name is unique case-insensitive" do
    Player.create!(name: "Armaan")
    dup = Player.new(name: "armaan")
    assert_not dup.valid?
  end

  test "ranked orders by wins desc, losses asc, name asc" do
    a = Player.create!(name: "A", wins_count: 2, losses_count: 5)
    b = Player.create!(name: "B", wins_count: 3, losses_count: 9)
    c = Player.create!(name: "C", wins_count: 2, losses_count: 1)
    d = Player.create!(name: "D", wins_count: 2, losses_count: 1)

    ranked = Player.ranked.where(id: [a.id, b.id, c.id, d.id]).to_a
    assert_equal [b, c, d, a], ranked
  end

  test "matches_exist? returns false when no matches" do
    p = Player.create!(name: "P1")
    assert_equal false, p.matches_exist?
  end
end