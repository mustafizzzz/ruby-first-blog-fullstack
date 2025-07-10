class HomeController < ApplicationController
  def index
    # only show the recent blogs uo to 3 days old
    @blogs = Blog.where("created_at >= ?", 60.minutes.ago).includes(:user).order(created_at: :desc)
  end

  def execute_button_to_test
    SimpleJob.perform_async("Mustafiz", 30)
    SimpleJob.perform_in(1.minutes, "1 Min Job", 60)
    SimpleJob.perform_in(1.minutes, "1 Min Job", 60)
    SimpleJob.perform_in(1.minutes, "1 Min Job", 60)
    SimpleJob.perform_in(1.minutes, "1 Min Job", 60)
  end
end
