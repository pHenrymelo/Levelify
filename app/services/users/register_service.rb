module Users
  class RegisterService < ApplicationService
    delegate :user_params, to: :context

    def call
      user = User.new(user_params)

      if user.save
        context.user = user
      else
        context.fail!(errors: user.errors.full_messages)
      end
    end
  end
end
