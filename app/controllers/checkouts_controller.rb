class CheckoutsController < ApplicationController

  def create
    product = Product.find(params[:id])  # <- this line is missing in your code

    @session = Stripe::Checkout::Session.create({
      payment_method_types: ['card'],
      line_items: [{
        price_data: {
          currency: "usd",
          product_data: {
            name: product.name,
          },
          unit_amount: (product.price * 100).to_i,  # Stripe expects amount in cents
        },
        quantity: 1,
      }],
      mode: 'payment',
      success_url: root_url,
      cancel_url: root_url,
    })

    redirect_to @session.url, allow_other_host: true

  end
end