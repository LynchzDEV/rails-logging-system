class ApplicationController < ActionController::Base
  before_action :log_request_info
  after_action :log_response_info

  private

  def log_request_info
    Rails.logger.info({
      event: 'request_started',
      controller: controller_name,
      action: action_name,
      params: params.except(:controller, :action),
      user_agent: request.user_agent,
      remote_ip: request.remote_ip
    }.to_json)
  end

  def log_response_info
    Rails.logger.info({
      event: 'request_completed',
      controller: controller_name,
      action: action_name,
      status: response.status,
      duration: "#{(Time.current.to_f * 1000).to_i}ms"
    }.to_json)
  end
end
