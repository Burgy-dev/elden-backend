class MarkerProgressesController < ApplicationController
  before_action :authorize_request

  # GET /progress
  def index
    progresses = @current_user.marker_progresses
    grouped = progresses.group_by(&:marker_type).transform_values { |arr| arr.map(&:marker_id) }
    render json: grouped
  end

  # PATCH /progress/toggle
  def toggle
    marker_id = params[:id]
    marker_type = params[:type]

    progress = @current_user.marker_progresses.find_by(marker_id: marker_id, marker_type: marker_type)

    if progress
      progress.destroy
      render json: { id: marker_id, type: marker_type, completed: false }
    else
      @current_user.marker_progresses.create!(marker_id: marker_id, marker_type: marker_type)
      render json: { id: marker_id, type: marker_type, completed: true }
    end
  end

  # PUT /progress/bulk
  def bulk
    %w[grace custom custom1].each do |type|
      ids = Array(params[type])
      existing = @current_user.marker_progresses.where(marker_type: type).pluck(:marker_id)
      new_ids = ids - existing

      new_ids.each do |id|
        @current_user.marker_progresses.create(marker_id: id, marker_type: type)
      end
    end

    render json: { ok: true }
  end

  private

  def authorize_request
    header = request.headers['Authorization']
    token = header.split(' ')[1] if header
    decoded = JWT.decode(token, Rails.application.secret_key_base, true, algorithm: 'HS256')[0]
    @current_user = User.find(decoded['user_id'])
  rescue
    render json: { error: 'Unauthorized' }, status: :unauthorized
  end
end
