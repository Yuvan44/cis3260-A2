class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :score
      t.string :status
      t.text :game_data

      t.timestamps
    end
  end
end
