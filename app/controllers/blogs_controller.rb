class BlogsController < ApplicationController
  before_action :require_login, except: [ :index, :show ]
  before_action :set_blog, only: [ :show, :edit, :update, :destroy ]
  before_action :authrorize_user, only: [ :edit, :update, :destroy ]
  def index
    @categories = Blog.distinct.pluck(:category).compact
    if params[:category].present? && params[:category]!="All"
      @blogs = Blog.where(category: params[:category]).includes(:user).order(created_at: :desc)
    else
      @blogs = Blog.includes(:user).order(created_at: :desc)
    end
  end

  def new
     @blog = Blog.new
  end

  def show
    # @blog is already set by set_blog
  end

  def edit
    # @blog already set and authorized
  end

  def create
    @blog = current_user.blogs.build(blog_params)
    if @blog.save
      flash[:notice]="Blog Created Successfully"
      redirect_to @blog # @blog will redirect to show page
    else
      flash[:alert]="Failed to create blog"
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @blog.update(blog_params)
      flash[:notice]="Blog Updated Successfully"
      redirect_to @blog # @blog will redirect to the show page
    else
      flash[:alert]="Failed to update blog"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @blog.destroy
      flash[:notice] = "Blog deleted"
      redirect_to blogs_path # bloogs_path is the index path
  end

  private

  def set_blog
    @blog =Blog.find(params[:id])
  end

  def blog_params
    params.require(:blog).permit(:title, :body, :category)
  end

  def require_login
    Rails.logger.debug "Checking if user is logged in"
    unless logged_in?
      flash[:alert]="Please log in to continue"
      redirect_to login_path
    end
  end

  def authrorize_user
    unless @blog.user == current_user
      flash[:alert] = "You are not authorized to do that"
      redirect_to blogs_path
    end
  end
end
