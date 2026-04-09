<?php

namespace App\Http\Controllers\Handyman;

use App\Http\Controllers\Controller;
use App\Models\Package;
use Illuminate\Http\Request;
use Srmklive\PayPal\Services\PayPal as PayPalClient;


class PaypalController extends Controller
{
   public function paypal(Request $request){
    $current_order = Package::findOrFail($request->package_id);
    $provider = new PayPalClient;
    $provider->setApiCredentials(config('paypal'));
    $paypalToken = $provider->getAccessToken();
    $response = $provider->createOrder([
     "intent" => "CAPTURE",
            "application_context" => [
                "return_url" => route('handyman_paypal_success'),
                "cancel_url" => route('handyman_paypal_canceled'),
            ],
            "purchase_units" => [
                0 => [
                    "amount" => [
                        "currency_code" => "USD",
                        "value" => number_format($current_order->price, 2, ".", ""),
                    ]
                ]
            ]
        ]);

         if (isset($response['id']) && isset($response['links'])) {
            foreach ($response['links'] as $link) {
                if ($link['rel'] == 'approve') {
                    session()->put('package_id', $request->package_id);
                    return redirect()->away($link['href']);
                }
            }
        }

        return redirect()->route('handyman_payment')->with('error', 'Payment failed or was not completed. Please try again.');

   }
}
