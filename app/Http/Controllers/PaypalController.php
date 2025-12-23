<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Srmklive\PayPal\Services\PayPal as PayPalClient;
use App\Models\Order;
use App\Models\Cart;

class PaypalController extends Controller
{
    public function payment(Request $request)
    {
        $order = Order::findOrFail($request->session()->get('id'));

        $provider = new PayPalClient;
        $provider->setApiCredentials(config('paypal'));
        $provider->getAccessToken();

        $data = [
            "intent" => "CAPTURE",
            "application_context" => [
                "return_url" => route('payment.success'),
                "cancel_url" => route('payment.cancel'),
            ],
            "purchase_units" => [
                [
                    "invoice_id" => $order->order_number,
                    "amount" => [
                        "currency_code" => "USD",
                        "value" => number_format($order->total_amount, 2, '.', '')
                    ]
                ]
            ]
        ];

        $response = $provider->createOrder($data);

        if (isset($response['id']) && $response['id'] != null) {
            foreach ($response['links'] as $link) {
                if ($link['rel'] === 'approve') {
                    return redirect()->away($link['href']);
                }
            }
        }

        request()->session()->flash('error', 'Something went wrong please try again!!!');
        return redirect()->back();
    }

    public function cancel()
    {
        request()->session()->flash('error', 'Your payment is canceled.');
        return redirect()->back();
    }

    public function success(Request $request)
    {
        $provider = new PayPalClient;
        $provider->setApiCredentials(config('paypal'));
        $provider->getAccessToken();
        $response = $provider->capturePaymentOrder($request['token']);

        if (isset($response['status']) && $response['status'] == 'COMPLETED') {
            $invoice_id = $response['purchase_units'][0]['invoice_id'];
            $order = Order::where('order_number', $invoice_id)->firstOrFail();

            $order->payment_status = 'paid';
            $order->save();

            Cart::where('user_id', auth()->user()->id)->where('order_id', $order->id)->delete();
            session()->forget('coupon');

            request()->session()->flash('success', 'You successfully pay from Paypal! Thank You');
            return redirect()->route('home');
        }

        request()->session()->flash('error', 'Something went wrong please try again!!!');
        return redirect()->back();
    }
}