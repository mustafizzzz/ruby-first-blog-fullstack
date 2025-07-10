require "sidekiq"

class SendWelcomeEmailJob
  include Sidekiq::Job

  def perform(user_id)
    user = User.find_by(id: user_id)
    puts "In perform the user is #{user.inspect}"
    return unless user
    UserMailer.welcome_email(user).deliver_now
  end
end
