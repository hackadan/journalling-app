class RegisteredTrackersController < ApplicationController
  before_action :set_registered_tracker, only: %i[ show edit update destroy ]
  def index
    @new_registered_tracker = RegisteredTracker.new
    @registered_trackers = RegisteredTracker.all
  end

  def show
  end
  def destroy
    @registered_tracker.destroy
    redirect_to registered_trackers_path
  end

  def edit
  end
  def update
    if @registered_tracker.update(registered_tracker_params)
      redirect_to @registered_tracker
    else
      render :update, status: :unprocessable_entity
    end
  end
  def new
    @registered_tracker = RegisteredTracker.new
  end

  def create
    @registered_tracker = RegisteredTracker.new(registered_tracker_params)
    if @registered_tracker.save
      redirect_to @registered_tracker
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def set_registered_tracker
      @registered_tracker = RegisteredTracker.find(params[:id])
    end
    def registered_tracker_params
      params.expect(registered_tracker: [ :keyword ])
    end
end
