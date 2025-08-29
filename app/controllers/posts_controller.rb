class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]

  def index
    @posts = Post.order(created_at: :desc)
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params_for_create)
    if @post.save
      redirect_to posts_path, notice: "投稿しました。"
    else
      flash.now[:alert] = "入力に不備があります。"
      render :new, status: :unprocessable_entity
    end
  end

  def show; end

  def edit; end

  def update
    if @post.post_password == params.dig(:post, :post_password)
      if @post.update(post_params_for_update)
        redirect_to posts_path, notice: "更新しました。"
      else
        flash.now[:alert] = "入力に不備があります。"
        render :edit, status: :unprocessable_entity
      end
    else
      flash.now[:alert] = "パスワードが違います。"
      render :edit, status: :unauthorized
    end
  end

  def destroy
    if @post.post_password == params.dig(:post, :post_password)
      @post.destroy
      redirect_to posts_path, notice: "削除しました。", status: :see_other
    else
      redirect_to post_path(@post), alert: "パスワードが違います。"
    end
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params_for_create
    params.require(:post).permit(:title, :body, :post_password)
  end

  def post_params_for_update
    params.require(:post).permit(:title, :body)
  end
end
