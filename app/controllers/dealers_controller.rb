# frozen_string_literal: true

# @see interactors/sync_dealers.rb for DealersController business logic
class DealersController < ApplicationController
  def index
    @pagy, @records = pagy(Dealer.order(:name))
  end

  def create
    result = SyncDealers.call

    if result.success?
      redirect_to dealers_path, notice: t('dealers.sync_disabled')
    else
      redirect_to dealers_path, alert: t(result.message)
    end
  end
end
