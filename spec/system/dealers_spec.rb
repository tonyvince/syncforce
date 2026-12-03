require 'rails_helper'

RSpec.describe 'Dealers', type: :system, js: true do
  it 'it shows dealer data on map' do
    visit root_path
    expect(page).to have_text I18n.t('dealers.map')
  end

  it 'renders the dealer list' do
    create(:dealer, name: 'Acme Bikes')
    visit root_path
    expect(page).to have_css('td', text: 'Acme Bikes')
  end

  it 'draws dealers on the map' do
    create(:dealer, name: 'Acme Bikes', latitude: 53.35, longitude: -6.26)
    visit root_path
    # Loads Google Charts from gstatic.com, so this needs network access.
    expect(page).to have_css('.dealer-map svg circle', wait: 15)
  end

  it 'starts a background sync and keeps the list rendered after Turbo navigates' do
    # spec_helper runs jobs inline; queue them here so the "already syncing" path is reachable.
    Delayed::Worker.delay_jobs = true
    create(:dealer, name: 'Acme Bikes')
    visit root_path
    click_button I18n.t('dealers.sync_data')

    expect(page).to have_text I18n.t('dealers.sync_disabled')
    expect(page).to have_css('td', text: 'Acme Bikes')
    expect(Delayed::Job.where(queue: 'salesforce_sync').count).to eq 1

    click_button I18n.t('dealers.sync_data')
    expect(page).to have_text I18n.t('salesforce_sync.busy')
  end
end
