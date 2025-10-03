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

	def latest
		id = Photo.order(created_at: :desc).limit(1).select(:id).first.id
		render json: { id: }
	end
end

