class HealthController < ApplicationController
  def index
    render json: { status: "ok", api: "agenda_api" }
  end
end
