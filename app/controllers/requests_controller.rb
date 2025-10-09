class RequestsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_request, only: [:show, :edit, :update, :destroy]
  before_action :authorize_request_owner!, only: [:edit, :update, :destroy]

  def index
    @requests = Request.includes(:user, :tags).recent
  end

  def show
  end

  def new
    @request = current_user.requests.build
  end

  def create
    @request = current_user.requests.build(request_params)

    if @request.save
      redirect_to @request, notice: 'Request was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @request.update(request_params)
      redirect_to @request, notice: 'Request was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @request.destroy
    redirect_to root_path, notice: 'Request was successfully deleted.'
  end

  private

  def set_request
    @request = Request.find(params[:id])
  end

  def authorize_request_owner!
    unless @request.user == current_user || current_user.admin?
      redirect_to root_path, alert: 'You are not authorized to perform this action.'
    end
  end

  def request_params
    params.require(:request).permit(:topic, :description, :reward, tag_ids: [], photos: [])
  end
end
