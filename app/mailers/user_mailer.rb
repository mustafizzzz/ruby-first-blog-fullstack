class UserMailer < ApplicationMailer
  default from: "mustafizansari35@gmail.com"

  def welcome_email(user)
    @user = user
    mail(to: @user.email, subject: "Welcome Mail test")
  end
end
