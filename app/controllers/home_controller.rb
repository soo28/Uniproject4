class HomeController < ApplicationController

	def index
	end

	def matches
		@matches = Match.all.order(id: :desc)
	end

	def table
		@teams = Team.includes(:results).all.order(id: :desc)
	end

	def contact_us
	end

	def send_email
		begin
			ContactMailer.contact_email(params[:name], params[:email], params[:subject], params[:message]).deliver_now
		rescue => e
		end
		redirect_to contact_us_url, notice: "We have received your contact request."
	end
end
