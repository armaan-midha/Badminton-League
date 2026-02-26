class CreateMatches < ActiveRecord::Migration[7.0]
  def change
    create_table :matches do |t|
      t.references :winner, null: false, foreign_key: { to_table: :players }
      t.references :loser,  null: false, foreign_key: { to_table: :players }

      t.timestamps
    end

    # winner_id and loser_id already have indexes because of t.references
    add_index :matches, :created_at
    add_check_constraint :matches, "winner_id <> loser_id", name: "matches_winner_not_equal_loser"
  end
end