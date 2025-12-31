class CreateMatches < ActiveRecord::Migration[6.1]
  def change
    create_table :matches do |t|
      t.bigint :team_a
      t.bigint :team_b
      t.datetime :scheduled_on

      t.timestamps
    end
    add_foreign_key :matches, :teams, column: "team_a"
    add_index :matches, :team_a
    add_foreign_key :matches, :teams, column: "team_b"
    add_index :matches, :team_b
  end
end
