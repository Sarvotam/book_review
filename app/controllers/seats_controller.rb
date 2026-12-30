class SeatsController < ApplicationController
	skip_before_filter :verify_authenticity_token, :only => :create
  def index
	  	  	# redirect_to root_path

  end

  def create
    @book = Book.find(params[:book_id])
    # the page sends "null,<row>_<col>,<row>_<col>", so drop the first entry
    @seat = params[:seat].to_s.split(",").drop(1)

    # All or nothing: the unique index on seats rejects any seat already taken,
    # even when two people book at the same moment.
    Seat.transaction do
      @seat.each do |x|
        Seat.create!(book: @book, user_id: current_user.id, row_col: x)
      end
    end
    redirect_to book_path(@book)
  rescue ActiveRecord::RecordNotUnique
    redirect_to book_path(@book), alert: "Sorry, one of those seats has just been booked. Nothing was reserved, please choose again."
  end


  def destroy
      @seat=Seat.find(params[:id])
      if @seat.user_id != current_user.id
        redirect_to root_url
        flash[:notice] = "cannot delete !!not your reserved seat"
        else
        @seat.destroy
        redirect_to root_path
        flash[:notice] = "Reserved seat cancelled"
      end
  end
  private
  def seat_params
  	
  end
end
