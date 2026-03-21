class ApplicationController < ActionController::API
  before_action :authenticate_user!

  def current_user
    @current_user
  end

  private

  def authenticate_user!
    token = request.headers["Authorization"]&.split(" ")&.last
    decoded_token = decode_jwt(token)

    if decoded_token
      @current_user = User.find_by(id: decoded_token[:user_id])
    end

    render json: { errors: [ "Unauthorized" ] }, status: :unauthorized unless @current_user
  end

  def decode_jwt(token)
    return nil unless token
    secret = Rails.application.secret_key_base
    decoded = JWT.decode(token, secret, true, { algorithm: "HS256" })[0]
    HashWithIndifferentAccess.new(decoded)
  recuse JWT::DecodeError
    nil
  end
end
