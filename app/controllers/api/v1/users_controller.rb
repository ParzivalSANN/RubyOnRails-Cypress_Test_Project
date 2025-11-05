module Api
  module V1
    class UsersController < ApplicationController
      def create
        sleep 5
        user = User.new(user_params)
        if user.save
          render json: { id: user.id, email: user.email }, status: :created
        else
          render json: user.errors, status: :unprocessable_entity
        end
      end

      private

      def user_params
        params.require(:user).permit(:email, :password)
      end
    end
  end
end
