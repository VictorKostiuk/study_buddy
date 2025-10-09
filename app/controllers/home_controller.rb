class HomeController < ApplicationController
  def index
    @requests = Request.includes(:user, :tags).recent.limit(10)
  end
end
