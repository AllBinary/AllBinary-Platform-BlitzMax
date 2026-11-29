' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo
' juses

Type EchoPaymentGatewayData Extends JObject
    

    Method jinit_EchoPaymentGatewayData:EchoPaymentGatewayData()
        Return Self
    End Method
End Type

Type EchoPaymentGatewayData_S
    Global jinst:EchoPaymentGatewayData_S
    Field TRANSACTION_TYPE:String
    Field MERCHANT_ECHO_ID:String
    Field ORDER_TYPE:String
    Field MERCHANT_PIN:String
    Field ISP_ECHO_ID:String
    Field ISP_PIN:String
    Field BILLING_IP_ADDRESS:String
    Field MERCHANT_EMAIL:String
    Field AUTHORIZATION:String
    Field BILLING_PREFIX:String
    Field BILLING_NAME:String
    Field BILLING_FIRST_NAME:String
    Field BILLING_LAST_NAME:String
    Field BILLING_COMPANY_NAME:String
    Field BILLING_ADDRESS1:String
    Field BILLING_ADDRESS2:String
    Field BILLING_CITY:String
    Field BILLING_STATE:String
    Field BILLING_ZIP:String
    Field BILLING_COUNTRY:String
    Field BILLING_PHONE:String
    Field BILLING_FAX:String
    Field BILLING_EMAIL:String
    Field CC_NUMBER:String
    Field CCEXP_MONTH:String
    Field CCEXP_YEAR:String
    Field CNP_RECURRING:String
    Field cnp_security:String
    Field COUNTER:String
    Field DEBUG:String
    Field EC_ACCOUNT:String
    Field EC_ACCOUNT_TYPE:String
    Field EC_ADDRESS1:String
    Field EC_ADDRESS2:String
    Field EC_BANK_NAME:String
    Field EC_CITY:String
    Field EC_EMAIL:String
    Field EC_FIRST_NAME:String
    Field EC_ID_COUNTRY:String
    Field EC_ID_EXP_MM:String
    Field EC_ID_EXP_DD:String
    Field EC_ID_EXP_YY:String
    Field EC_ID_NUMBER:String
    Field EC_ID_STATE:String
    Field EC_ID_TYPE:String
    Field EC_LAST_NAME:String
    Field EC_BUSINESS_NAME:String
    Field EC_LICENSE_NUMBER:String
    Field EC_LICENSE_STATE:String
    Field EC_MERCHANT_REF:String
    Field EC_NBDS_CODE:String
    Field EC_OTHER_NAME:String
    Field EC_PAYEE:String
    Field EC_PAYMENT_TYPE:String
    Field EC_RT:String
    Field EC_SERIAL_NUMBER:String
    Field EC_STATE:String
    Field EC_TRANSACTION_DT:String
    Field EC_ZIP:String
    Field GRAND_TOTAL:String
    Field MERCHANT_TRACE_NBR:String
    Field ORDER_NUMBER:String
    Field ORIGINAL_AMOUNT:String
    Field ORIGINAL_TRANDATE_MM:String
    Field ORIGINAL_TRANDATE_DD:String
    Field ORIGINAL_TRANDATE_YYYY:String
    Field ORIGINAL_REFERENCE:String
    Field PRODUCT_DESCRIPTION:String
    Field PURCHASE_ORDER_NUMBER:String
    Field SALES_TAX:String

    Function jc:EchoPaymentGatewayData_S()
        If jinst = Null Then
            jinst = New EchoPaymentGatewayData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TRANSACTION_TYPE = "transaction_type"
        Self.MERCHANT_ECHO_ID = "merchant_echo_id"
        Self.ORDER_TYPE = "order_type"
        Self.MERCHANT_PIN = "merchant_pin"
        Self.ISP_ECHO_ID = "isp_echo_id"
        Self.ISP_PIN = "isp_pin"
        Self.BILLING_IP_ADDRESS = "billing_ip_address"
        Self.MERCHANT_EMAIL = "merchant_email"
        Self.AUTHORIZATION = "authorization"
        Self.BILLING_PREFIX = "billing_prefix"
        Self.BILLING_NAME = "billing_name"
        Self.BILLING_FIRST_NAME = "billing_first_name"
        Self.BILLING_LAST_NAME = "billing_last_name"
        Self.BILLING_COMPANY_NAME = "billing_company_name"
        Self.BILLING_ADDRESS1 = "billing_address1"
        Self.BILLING_ADDRESS2 = "billing_address2"
        Self.BILLING_CITY = "billing_city"
        Self.BILLING_STATE = "billing_state"
        Self.BILLING_ZIP = "billing_zip"
        Self.BILLING_COUNTRY = "billing_country"
        Self.BILLING_PHONE = "billing_phone"
        Self.BILLING_FAX = "billing_fax"
        Self.BILLING_EMAIL = "billing_email"
        Self.CC_NUMBER = "cc_number"
        Self.CCEXP_MONTH = "ccexp_month"
        Self.CCEXP_YEAR = "ccexp_year"
        Self.CNP_RECURRING = "cnp_recurring"
        Self.cnp_security = "cnp_security"
        Self.COUNTER = "counter"
        Self.DEBUG = "debug"
        Self.EC_ACCOUNT = "ec_account"
        Self.EC_ACCOUNT_TYPE = "ec_account_type"
        Self.EC_ADDRESS1 = "ec_address1"
        Self.EC_ADDRESS2 = "ec_address2"
        Self.EC_BANK_NAME = "ec_bank_name"
        Self.EC_CITY = "ec_city"
        Self.EC_EMAIL = "ec_email"
        Self.EC_FIRST_NAME = "ec_first_name"
        Self.EC_ID_COUNTRY = "ec_id_country"
        Self.EC_ID_EXP_MM = "ec_id_exp_mm"
        Self.EC_ID_EXP_DD = "ec_id_exp_dd"
        Self.EC_ID_EXP_YY = "ec_id_exp_yy"
        Self.EC_ID_NUMBER = "ec_id_number"
        Self.EC_ID_STATE = "ec_id_state"
        Self.EC_ID_TYPE = "ec_id_type"
        Self.EC_LAST_NAME = "ec_last_name"
        Self.EC_BUSINESS_NAME = "ec_BUSINESS_NAME"
        Self.EC_LICENSE_NUMBER = "ec_LICENSE_NUMBER"
        Self.EC_LICENSE_STATE = "ec_LICENSE_STATE"
        Self.EC_MERCHANT_REF = "ec_MERCHANT_REF"
        Self.EC_NBDS_CODE = "ec_NBDS_CODE"
        Self.EC_OTHER_NAME = "ec_other_name"
        Self.EC_PAYEE = "ec_payee"
        Self.EC_PAYMENT_TYPE = "ec_payment_type"
        Self.EC_RT = "ec_rt"
        Self.EC_SERIAL_NUMBER = "ec_serial_number"
        Self.EC_STATE = "ec_state"
        Self.EC_TRANSACTION_DT = "ec_transaction_dt"
        Self.EC_ZIP = "ec_zip"
        Self.GRAND_TOTAL = "grand_total"
        Self.MERCHANT_TRACE_NBR = "merchant_trace_nbr"
        Self.ORDER_NUMBER = "order_number"
        Self.ORIGINAL_AMOUNT = "original_amount"
        Self.ORIGINAL_TRANDATE_MM = "original_trandate_mm"
        Self.ORIGINAL_TRANDATE_DD = "original_trandate_dd"
        Self.ORIGINAL_TRANDATE_YYYY = "original_trandate_yyyy"
        Self.ORIGINAL_REFERENCE = "original_reference"
        Self.PRODUCT_DESCRIPTION = "product_description"
        Self.PURCHASE_ORDER_NUMBER = "purchase_order_number"
        Self.SALES_TAX = "sales_tax"
    End Method
End Type

