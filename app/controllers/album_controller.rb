class AlbumController < ApplicationController
  def index
    @photos = Photo.all
  end
end

