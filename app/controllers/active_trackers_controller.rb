class ActiveTrackersController < ApplicationController
  before_action :set_active_tracker, only: %i[ show edit update destroy ]
  before_action :set_entry, only: %i[ index show destroy new create ]
  before_action :set_available_registered_trackers, only: %i[ new create edit update ]
  before_action :set_active_trackers, only: %i[ create destroy ]


  # GET /active_trackers or /active_trackers.json
  def index
    # if @entry
    # end
    @active_trackers = ActiveTracker.all
  end

  # GET /active_trackers/1 or /active_trackers/1.json
  def show
  end

  # GET /active_trackers/new
  def new
    @active_tracker = @entry.active_trackers.build
  end

  # GET /active_trackers/1/edit
  def edit
  end

  # POST /active_trackers or /active_trackers.json
  def create
    @active_tracker = @entry.active_trackers.build(active_tracker_params)

    if @active_tracker.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @entry }
      end
    else
      set_available_registered_trackers
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /active_trackers/1 or /active_trackers/1.json
  def update
    respond_to do |format|
      if @active_tracker.update(active_tracker_params)
        format.html { redirect_to @active_tracker, notice: "Active tracker was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @active_tracker }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @active_tracker.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /active_trackers/1 or /active_trackers/1.json
  def destroy
    @active_tracker.destroy!
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @entry }
    end
    # render turbo_stream: turbo_stream.remove("active_tracker_#{@active_tracker.registered_tracker.id}")

  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_active_tracker
      @active_tracker = ActiveTracker.find(params.expect(:id))
    end

    def set_entry
      @entry = Entry.find(params.expect(:entry_id))
    end

    # Only allow a list of trusted parameters through.
    def active_tracker_params
      params.expect(active_tracker: [ :value, :registered_tracker_id ])
    end

    def set_active_trackers
      @active_trackers = @entry.active_trackers.includes(:registered_tracker)
    end

    def set_available_registered_trackers
      used_ids = @entry.active_trackers
                       .where.not(id: @active_tracker&.id)
                       .pluck(:registered_tracker_id)


      @available_registered_trackers =
        RegisteredTracker
          .where.not(id: used_ids)
          .or(RegisteredTracker.where(id: @active_tracker&.registered_tracker_id))
          .order(:keyword)
      end
end
