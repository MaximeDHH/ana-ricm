class Admin::ActualitesController < Admin::BaseController
  before_action :set_actualite, only: %i[edit update destroy]

  def index
    @actualites = Actualite.order(date_publication: :desc)
  end

  def new
    @actualite = Actualite.new(date_publication: Date.current, publie: false)
  end

  def create
    @actualite = Actualite.new(actualite_params)
    if @actualite.save
      redirect_to admin_actualites_path, notice: "Actualité créée."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @actualite.update(actualite_params)
      redirect_to admin_actualites_path, notice: "Actualité mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @actualite.destroy
    redirect_to admin_actualites_path, notice: "Actualité supprimée."
  end

  private

  def set_actualite
    @actualite = Actualite.find(params[:id])
  end

  def actualite_params
    params.require(:actualite).permit(:titre, :contenu, :date_publication, :publie)
  end
end
