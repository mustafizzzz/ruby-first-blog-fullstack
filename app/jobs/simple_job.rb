require "sidekiq"

class SimpleJob
  include Sidekiq::Job

  def perform(*args)
    puts "Hello This is a simple job!"
  end
end
