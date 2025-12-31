class ContactMailer < ApplicationMailer

	def contact_email(name, email, subject, message)
		@name = name
    @email = email
    @message = message
    mail(to: "test@yopmail.com", subject: subject)
	end
end
