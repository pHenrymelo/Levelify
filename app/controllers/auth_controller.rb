class AuthController < ApplicationController
  skip_before_action :authenticate_user!, only: [ :create ]
  def login
    result = Auth::LoginService.call(
      email: params[:email],
      password: params[:password]
    )

    if result.success?
      render json: {
        access_token: result.access_token,
        user: result.user
      }, status: :ok
    else
      reder json: { errors: result.errors }, status: :unauthorized
    end
  end
end
