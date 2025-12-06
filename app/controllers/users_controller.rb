class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user,           only: [:show, :edit, :update]
  before_action :ensure_correct_user, only: [:edit, :update]
  def index 
    @users = User.all
    @user  = current_user      
    @book  = Book.new          
    
  end
  def edit
    # @user は set_user で取得済み
    # ensure_correct_user で他人ならここに来る前にリダイレクトされる
  end

  def update
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "You have updated user successfully."
    else
      render :edit
    end
  end

  def show
    @book  = Book.new 
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def ensure_correct_user
    # ★ ここがポイント
    redirect_to user_path(current_user), alert: "You can only edit your own profile." unless @user == current_user
  end

  def user_params
    params.require(:user).permit(:name, :introduction, :profile_image)
  end
end

