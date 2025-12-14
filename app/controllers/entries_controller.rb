class EntriesController < ApplicationController
  before_action :set_entry, only: %i[ show edit update destroy ]
  def index
    @entries = Entry.all
  end

  def destroy
    @entry.destroy
    redirect_to entries_path
  end
  def show
  end
  def new
    @entry = Entry.new
  end

  def edit
  end
  def update
    if @entry.update(entry_params)
      redirect_to @entry
    else
      render :update, status: :unprocessable_entity
    end
  end
  def create
    @entry = Entry.new(entry_params)
    if @entry.save
      redirect_to @entry
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def set_entry
      @entry = Entry.find(params[:id])
    end

    def entry_params
      params.expect(entry: [ :mood_score, :sleep_score, :food_score, :activity_score, :accomplishment_score, :journal_entry])
    end
end
