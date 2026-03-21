class UsersController < ApplicationController
  skip_before_action :authenticate_user!, only: [ :create ]

  def create
    result = Users::RegisterService.call(user_params: user_params)

    if result.success?
      render json: result.user, status: :created
    else
      render json: { errors: result.errors }, status: :unprocessable_entry
    end
  end

  private
  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation)
  end
end
