class PlaylistsController < ApplicationController
    before_action :set_playlist, only: %i[show edit update destroy]

    def index
        @playlists = Playlist.all
    end
    def search
        @playlists = Playlist.where("name LIKE ?", "%" + params[:query] + "%")
    end
    def show
        @playlist = Playlist.find(params[:id])
        @songs = @playlist.songs
    end
    def new
        @playlist = Playlist.new
    end
    def create
        @playlist = Playlist.new(playlist_params)
        if @playlist.save
            puts("Saved Successfully")
            redirect_to songs_path
        else
            render :new, status: :unprocessable_entity
        end
    end
    def edit
        @playlist = Playlist.find(params[:id])
    end
    def update
        @playlist = Playlist.find(params[:id])
        if @playlist.update(playlist_params)
            redirect_to @playlist
        else
            render :edit
        end
    end
    def destroy
        @playlist.destroy
        redirect_to playlists_path
    end
    def addToPlaylist
        @playlist = Playlist.find(params[:playlist_ids])
        @song = Song.find(params[:id])
        @playlist.songs << @song
        redirect_to playlist_path(@playlist)
    end
    def removeFromPlaylist
        @playlist = Playlist.find(params[:playlist_id])
        @playlist.songs.delete(Song.find(params[:id]))
        redirect_to playlist_path(@playlist)
    end
    private
        def set_playlist
            @playlist = Playlist.find(params[:id])
        end
        def playlist_params
            params.require(:playlist).permit(:name, :song, song_ids: [])
        end
end
