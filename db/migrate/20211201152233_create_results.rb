class CreateResults < ActiveRecord::Migration[6.1]
  def change
    create_table :results do |t|
      t.references :match, null: false, foreign_key: true
      t.references :team, null: false, foreign_key: true
      t.boolean :won, default: false
      t.boolean :lose, default: false
      t.boolean :draw, default: false

      t.timestamps
    end
    add_index :results, :won
    add_index :results, :lose
    add_index :results, :draw
  end
end
