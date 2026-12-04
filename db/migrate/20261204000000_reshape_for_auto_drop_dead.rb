class ReshapeForAutoDropDead < ActiveRecord::Migration[8.1]
  def up
    # old interactive games have no transcript, so they can't be shown
    execute "DELETE FROM games"

    add_column :users, :username, :string

    remove_column :games, :score
    remove_column :games, :status
    remove_column :games, :game_data

    add_column :games, :players, :integer, null: false
    add_column :games, :sides, :integer, null: false
    add_column :games, :dice_count, :integer, null: false
    add_column :games, :transcript, :text, null: false
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
