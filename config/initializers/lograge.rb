Rails.application.configure do
  config.lograge.enabled = true
  config.lograge.formatter = Lograge::Formatters::Json.new
  config.logger = ActiveSupport::Logger.new(Rails.root.join('log', 'application.log'))
  config.log_level = :info
  config.lograge.custom_options = lambda do |event|
    {
      time: Time.current.iso8601,
      level: 'INFO',
      request_id: event.payload[:request_id],
      user_agent: event.payload[:user_agent],
      remote_ip: event.payload[:remote_ip],
      params: event.payload[:params]&.except('controller', 'action')
    }
  end

  config.lograge.custom_payload do |controller|
    {
      host: controller.request.host,
      user_agent: controller.request.user_agent,
      remote_ip: controller.request.remote_ip
    }
  end
end
