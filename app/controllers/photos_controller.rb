class PhotosController < ApplicationController
  def new
    @photo = Photo.new
  end

  def create
    @photo = Photo.new
    @photo.image.attach(params[:photo][:image])
    if @photo.save
    else
      render :new, alert: "Erreur"
    end
  end
end

