class EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event, only: %i[
    show
    edit
    update
    destroy
  ]
  before_action :check_owner!, only: %i[edit update destroy]


  def index
  @events = current_user.events
  end

  def show
  end

  def new
    @event = Event.new
  end

  def edit
  end

  def create
  @event = current_user.events.build(event_params)

  if @event.save
    redirect_to @event, notice: "Event created successfully."
  else
    render :new, status: :unprocessable_entity
  end
end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: "Event updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy

    redirect_to events_path, notice: "Event deleted."
  end

  # custom action
  """def planned
    @events = Event.planned
  end
  """
   def planned
    @events = current_user.events.planned_events.order(:start_date)
  end

  def completed_events
    @events = current_user.events.completed_events.order(:start_date)
  end

  def free_events
    @events = current_user.events.free.order(:start_date)
  end

  def this_week
    @events = current_user.events.this_week.order(:start_date)
  end

  def cancelled_events
    @events = current_user.events.where(status: :cancelled).order(:start_date)
  end

  def upcoming_events
    @events = current_user.events
                      .where("start_date >= ?", Date.today)
                      .order(:start_date)
                      .limit(3)
  end

  def cancelled_only
    @events = current_user.events.cancelled
  end

  def search
    keyword = params[:q]
    @events = current_user.events.where("title ILIKE ?", "%#{keyword}%")
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def check_owner!
     redirect_to events_path, alert: "No permission" if @event.user != current_user
  end

  def event_params
    params.require(:event).permit(
      :title,
      :description,
      :category_id,
      :start_date,
      :end_date,
      :price,
      :status,
      location_ids: [],
    )
  end
end
