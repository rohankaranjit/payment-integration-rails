class PaymentsController < ApplicationController
  def new
  end

  def create
    session = Stripe::Checkout::Session.create(
      payment_method_types: [ "card" ],
      line_items: [ {
        price_data: {
          currency: "usd",
          product_data: {
            name: "Buy Me a Coffee"
          },
          unit_amount: 500 # 500 cents = $5
        },
        quantity: 1
      } ],
      mode: "payment",
      success_url: "#{root_url}payments/success",
      cancel_url: "#{root_url}payments/cancel",
    )

    redirect_to session.url, allow_other_host: true
  end

  def success
  end

  def cancel
  end
end
