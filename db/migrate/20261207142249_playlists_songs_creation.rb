class PlaylistsSongsCreation < ActiveRecord::Migration[8.1]
  def change
    create_table :playlists_songs, id: false do |t|
      t.belongs_to :song
      t.belongs_to :playlist
    end
  end
end
