class DropPlaylists < ActiveRecord::Migration[8.1]
  def up
    drop_table :playlists
  end

  def down
    fail ActiveRecord::IrreversibleMigration
  end
end

