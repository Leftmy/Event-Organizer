class EventsController < ApplicationController
  before_action :set_event, only: %i[
    show
    edit
    update
    destroy
  ]

  def index
    @events = Event.all
  end

  def show
  end

  def new
    @event = Event.new
  end

  def edit
  end

  def create
    @event = Event.new(event_params)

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
    @events = Event.planned_events.order(:start_date)
  end

  def completed_events
    @events = Event.completed_events.order(:start_date)
  end

  def free_events
    @events = Event.free.order(:start_date)
  end

  def this_week
    @events = Event.this_week.order(:start_date)
  end

  def cancelled_events
    @events = Event.where(status: :cancelled).order(:start_date)
  end

  def upcoming_events
    @events = Event.order(:start_date).limit(3)
  end

  def cancelled_only
    @events = Event.cancelled
  end

  def search
    keyword = params[:q]
    @events = Event.where("title LIKE ?", "%#{keyword}%")
  end

  private

  def set_event
    @event = Event.find(params[:id])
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
