class Song < ApplicationRecord
    has_one_attached :featured_image 
    has_one_attached :featured_audio
    has_and_belongs_to_many :playlists
end
