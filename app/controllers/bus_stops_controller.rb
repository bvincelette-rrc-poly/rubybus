class BusStopsController < ApplicationController
  PER_PAGE = 10 # 每页显示 10 条数据

  def index
    @page = params[:page].to_i > 0 ? params[:page].to_i : 1 # 当前页码，默认第 1 页
    @total_bus_stops = BusStop.count # 总记录数
    @total_pages = (@total_bus_stops.to_f / PER_PAGE).ceil # 总页数

    if params[:query].present?
      @bus_stops = BusStop.where("name LIKE ?", "%#{params[:query]}%")
                          .offset((@page - 1) * PER_PAGE)
                          .limit(PER_PAGE)
    else
      @bus_stops = BusStop.all.offset((@page - 1) * PER_PAGE)
                              .limit(PER_PAGE)
    end
  end

  def show
    @bus_stop = BusStop.find(params[:id])
  end

  def about
  end
end