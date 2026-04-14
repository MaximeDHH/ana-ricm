class PagesController < ApplicationController
  def accueil
    @derniere_actu = Actualite.publiees.recentes.first
    @sections      = Section.actives
  end

  def organisation
    @sections = Section.order(:numero)
    @membres  = Membre.includes(:section).order(:nom)
  end

  def histoire
  end

  def adhesion
  end

  def contact
  end

  def contact_send
    nom     = params[:nom].to_s.strip
    email   = params[:email].to_s.strip
    sujet   = params[:sujet].to_s.strip
    message = params[:message].to_s.strip

    if nom.blank? || email.blank? || sujet.blank? || message.blank?
      flash[:alert] = "Tous les champs sont obligatoires."
      return redirect_to contact_path
    end

    unless email.match?(/\A[^@\s]+@[^@\s]+\.[^@\s]+\z/)
      flash[:alert] = "Adresse email invalide."
      return redirect_to contact_path
    end

    ContactMailer.message(nom:, email:, sujet:, message:).deliver_later
    flash[:notice] = "Votre message a bien été envoyé. Nous vous répondrons dans les meilleurs délais."
    redirect_to contact_path
  end
end
