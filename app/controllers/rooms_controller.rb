class RoomsController < ApplicationController

  def index
    @rooms = current_user.rooms
  end

  def show
    @room = Room.find(params[:id])
  end

  def new
    @room = Room.new
  end

  def create
    @room = Room.new(room_params)
    @room.user = current_user
    if @room.save
      redirect_to rooms_path
    else
      render :new
    end
  end

  def edit
  @room = Room.find(params[:id])
  end

  def update
    @room = Room.find(params[:id])
    if @room.update(room_params)
      redirect_to room_path(@room)
    else
      render :edit
    end 
  end

  def destroy
    @room = Room.find(params[:id])
    @room.destroy
    redirect_to rooms_path
  end

  def search
   @rooms = Room.all

   if params[:area].present?
     @rooms = @rooms.where("address LIKE ?", "%#{params[:area]}%")
   end

   if params[:keyword].present?
     keyword = "%#{params[:keyword]}%"
     @rooms = @rooms.where("name LIKE ? OR description LIKE ?", keyword, keyword)
   end
 end

  private

  def room_params
    params.require(:room).permit(:name, :description, :price, :address, :image)
  end

end