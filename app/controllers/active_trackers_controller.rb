class ActiveTrackersController < ApplicationController
  before_action :set_active_tracker, only: %i[ show edit update destroy ]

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
    @active_tracker = ActiveTracker.new
  end

  # GET /active_trackers/1/edit
  def edit
  end

  # POST /active_trackers or /active_trackers.json
  def create
    @active_tracker = ActiveTracker.new(active_tracker_params)

    respond_to do |format|
      if @active_tracker.save
        format.html { redirect_to @active_tracker, notice: "Active tracker was successfully created." }
        format.json { render :show, status: :created, location: @active_tracker }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @active_tracker.errors, status: :unprocessable_entity }
      end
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
      format.html { redirect_to active_trackers_path, notice: "Active tracker was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_active_tracker
      @active_tracker = ActiveTracker.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def active_tracker_params
      params.expect(active_tracker: [ :value, :registered_tracker_id, :entry_id ])
    end
end
