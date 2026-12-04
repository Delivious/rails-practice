class PlaylistsController < ApplicationController
    before_action :set_playlist, only: %i[show edit update destroy]

    def index
       @playlists = Playlist.all
    end
    def search
        @playlists = Playlist.where("name LIKE ?", "%" + params[:query] + "%").or(Playlist.where("author LIKE ?", "%" + params[:query] + "%")).all
    end
    def searchSong
        @songs = Playlist.Songs.where("name LIKE ?", "%" + params[:query] + "%").or(Playlist.Songs.where("author LIKE ?", "%" + params[:query] + "%")).all
    end
    def show
        @playlist = Playlist.find(params[:id])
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
            puts("Did not save successfully")
            render :new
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
    private
        def set_playlist
            @playlist = Playlist.find(params[:id])
        end
        def playlist_params
            params.require(:playlist).permit(:name)
        end
end
