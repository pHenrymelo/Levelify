module Auth
  class LoginService < ApplicationService
    delegate :email, :password, to: :context

    def call
      user = User.find_by(email: email)

      if user&.authenticate(password)
        context.access_token = JWT.encode(payload, secret)
        context.user = user
      else
        context.fail!(errors: [ "Invalid credentials" ])
      end
    end

    private

    def generate_token(user)
      payload = {
        user_id: user.id,
        exp: 15.minutes.from_now.to_i
      }

      secret = Rails.application.secret_key_base

      JWT.encode(payload, secret)
    end
  end
end
