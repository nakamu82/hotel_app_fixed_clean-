class UsersController < ApplicationController
  before_action :authenticate_user!
  
  #メール・パスワードの編集は Devise が担当
  #プロフィール編集は UsersController が担当

  def show
    @user = current_user
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(profile_params)
      redirect_to user_path(@user), notice: "profileを更新しました"
    else
      render :edit
    end
  end

  def profile_params
    params.require(:user).permit(:name, :introduction, :icon)
  end

end

