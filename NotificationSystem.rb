class EmailNotifier
  def send_notification(message)
    puts "Email: #{message}"
  end
end

class SMSNotifier
  def send_notification(message)
    puts "SMS: #{message}"
  end
end

class PushNotifier
  def send_notification(message)
    puts "Push Notification: #{message}"
  end
end

class NotificationService

  def initialize(notifier)
    @notifier = notifier
  end

  def notify(message)
    @notifier.send_notification(message)
  end

end

email = EmailNotifier.new
sms = SMSNotifier.new
push = PushNotifier.new

service1 = NotificationService.new(email)
service1.notify("Welcome!")

service2 = NotificationService.new(sms)
service2.notify("Your OTP is 1234")

service3 = NotificationService.new(push)
service3.notify("You have a new message")