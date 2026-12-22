class UsersController < ApplicationController
    before_action :authenticate_user!

    def logout
        destroy_user_session_path
        render new_user_session_path
    end
end