class SongsController < ApplicationController
    before_action :set_song, only: %i[show edit update destroy]

    def index
       @songs = Song.all
    end
    def search
        @songs = Song.where("name LIKE ?", "%" + params[:query] + "%").or(Song.where("author LIKE ?", "%" + params[:query] + "%")).all
    end
    def searchForPlay
        @songs = Songs.where("name LIKE ?", "%" + params[:query] + "%").or(Songs.where("author LIKE ?", "%" + params[:query] + "%")).all
    end
    def show
        @song = Song.find(params[:id])
    end
    def new
        @song = Song.new
    end
    def create 
        @song = Song.new((song_params))
        if @song.save
            redirect_to @song
        else
            render :new
        end
    end
    def edit
        @song = Song.find([params[:id]])
    end
    def update
        @song = Song.find(params[:id])
        if @song.update(song_params)
            redirect_to @song
        else
            render :edit
        end
    end
    def destroy
        @song.destroy
        redirect_to songs_path
    end
    private
        def set_song
            @song = Song.find(params[:id])
        end 
        def song_params
            params.expect(song: [:name, :author, :desc, :featured_image, :featured_audio])
        end
end
