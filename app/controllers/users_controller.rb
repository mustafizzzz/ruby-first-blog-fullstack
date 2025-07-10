class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
    begin
      SendWelcomeEmailJob.perform_async(@user.id)
    rescue => e
      Rails.logger.error("Email Job Failed: #{e.message}")
      flash[:alert] = "User created, but welcome email couldn't be sent."
    end
      flash[:notice] = "User Created Successfully"
      redirect_to login_path
    else
      flash.now[:alert] = "Please fix the errors below"
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password)
  end
end
