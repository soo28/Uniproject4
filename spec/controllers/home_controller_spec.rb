require 'rails_helper'

RSpec.describe HomeController, type: :controller do

  it { should route(:get, '/').to(action: :index) }
  it { should route(:get, 'matches').to(action: :matches) }
  it { should route(:get, 'table').to(action: :table) }
  it { should route(:get, 'contact_us').to(action: :contact_us) }
  it { should route(:post, 'send_email').to(action: :send_email) }

  describe 'GET #index' do
    before { get :index }
    it { expect(response).to have_http_status(:ok) }
  end

  describe 'GET #matches' do
    before { get :matches }
    it { expect(response).to have_http_status(:ok) }
  end

  describe 'GET #table' do
    before { get :table }
    it { expect(response).to have_http_status(:ok) }
  end

  describe 'GET #contact_us' do
    before { get :contact_us }
    it { expect(response).to have_http_status(:ok) }
  end

  describe 'POST #send_email' do
    before { post :send_email }
    it { expect(response).to have_http_status(:found) }
  end
end
