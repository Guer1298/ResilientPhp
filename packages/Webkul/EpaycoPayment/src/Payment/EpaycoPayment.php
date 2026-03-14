<?php

namespace Webkul\EpaycoPayment\Payment;

use Webkul\Payment\Payment\Payment;

class EpaycoPayment extends Payment
{
    protected $code = 'epayco_payment';

    public function getRedirectUrl()
    {
        return route('epayco.process');
    }

    public function getAdditionalDetails()
    {
        return [
            'title' => $this->getConfigData('title'),
            'description' => $this->getConfigData('description'),
        ];
    }

    public function getConfigData($field)
    {
        return core()->getConfigData('sales.payment_methods.epayco_payment.' . $field);
    }
}
