class ReservationsController < ApplicationController
  before_action :authenticate_user!

  def new
    @room = Room.find(params[:room_id])
    @reservation = Reservation.new
  end

  def create
    @room = Room.find(params[:room_id])
    @reservation = current_user.reservations.new(reservation_params)
    @reservation.room = @room

    if @reservation.save
      redirect_to reservations_path, notice: "予約が完了しました"
    else
      render :new
    end
  end

  def index
    @reservations = current_user.reservations.all
  end

  def reservation_params 
    params.require(:reservation).permit(:start_date, :end_date, :people)
  end

  def confirm
    Rails.logger.info params.inspect

    @room = Room.find(params[:room_id])
    @reservation = current_user.reservations.new(reservation_params)
    @reservation.room = @room

    if @reservation.invalid?
      return render :new
    end
    
    @nights = @reservation.end_date.to_date - @reservation.start_date.to_date
    @total_price = @nights * @reservation.people * @room.price
 end
end
