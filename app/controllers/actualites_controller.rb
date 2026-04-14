class ActualitesController < ApplicationController
  def index
    @actualites = Actualite.publiees.recentes
  end

  def show
    @actualite = Actualite.find(params[:id])
  end
end
