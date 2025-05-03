class DashboardController < ApplicationController
  allow_unauthenticated_access only: :index

  def index
    @stories = Story.all
  end
end
