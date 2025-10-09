class Admin::TagsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!
  before_action :set_tag, only: [:edit, :update, :destroy]

  def index
    @tags = Tag.all.order(:title)
  end

  def new
    @tag = Tag.new
  end

  def create
    @tag = Tag.new(tag_params)

    if @tag.save
      redirect_to admin_tags_path, notice: 'Tag was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @tag.update(tag_params)
      redirect_to admin_tags_path, notice: 'Tag was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @tag.destroy
      redirect_to admin_tags_path, notice: 'Tag was successfully deleted.'
    else
      redirect_to admin_tags_path, alert: 'Cannot delete tag with associated requests.'
    end
  end

  private

  def set_tag
    @tag = Tag.find(params[:id])
  end

  def authorize_admin!
    unless current_user.admin?
      redirect_to root_path, alert: 'Only administrators can access this page.'
    end
  end

  def tag_params
    params.require(:tag).permit(:title)
  end
end
