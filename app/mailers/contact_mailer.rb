class ContactMailer < ApplicationMailer
  default to: "contact@anciens-du-ricm.org"

  def message(params)
    @nom     = params[:nom]
    @email   = params[:email]
    @sujet   = params[:sujet]
    @message = params[:message]

    mail(
      reply_to: @email,
      subject:  "[ANA RICM] #{@sujet}"
    )
  end
end
