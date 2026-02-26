class CreatePlayers < ActiveRecord::Migration[7.0]
  def change
    create_table :players do |t|
      t.string  :name, null: false
      t.integer :wins_count, null: false, default: 0
      t.integer :losses_count, null: false, default: 0

      t.timestamps
    end

    add_index :players, :name, unique: true
    add_check_constraint :players, "wins_count >= 0", name: "players_wins_count_non_negative"
    add_check_constraint :players, "losses_count >= 0", name: "players_losses_count_non_negative"
  end
end