' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet
' juses

Type AuthorizeNetData Extends JObject
    

    Method jinit_AuthorizeNetData:AuthorizeNetData()
        Return Self
    End Method
End Type

Type AuthorizeNetData_S
    Global jinst:AuthorizeNetData_S
    Field X_LOGIN:String
    Field X_TRAN_KEY:String
    Field X_VERSION:String
    Field X_TEST_REQUEST:String
    Field X_RELAY_RESPONSE:String
    Field X_DUPLICATE_WINDOW:String
    Field X_FIRST_NAME:String
    Field X_LAST_NAME:String
    Field X_COMPANY:String
    Field X_ADDRESS:String
    Field X_CITY:String
    Field X_STATE:String
    Field X_ZIP:String
    Field X_COUNTRY:String
    Field X_PHONE:String
    Field X_FAX:String
    Field X_CUST_ID:String
    Field X_CUSTOMER_IP:String
    Field X_CUSTOMER_TAX_ID:String
    Field X_EMAIL_CUSTOMER:String
    Field X_EMAIL:String
    Field X_EMAIL_MERCHANT:String
    Field X_INVOICE_NUM:String
    Field X_DESCRIPTION:String
    Field X_SHIP_TO_FIRST_NAME:String
    Field X_SHIP_TO_LAST_NAME:String
    Field X_SHIP_TO_COMPANY:String
    Field X_SHIP_TO_ADDRESS:String
    Field X_SHIP_TO_CITY:String
    Field X_SHIP_TO_STATE:String
    Field X_SHIP_TO_ZIP:String
    Field X_SHIP_TO_COUNTRY:String
    Field X_AMOUNT:String
    Field X_CURRENCY_CODE:String
    Field X_METHOD:String
    Field X_TYPE:String
    Field X_RECURRING_BILLING:String
    Field X_BANK_ABA_CODE:String
    Field X_BANK_ACCT_NUM:String
    Field X_BANK_ACCT_TYPE:String
    Field X_BANK_NAME:String
    Field X_BANK_ACCT_NAME:String
    Field X_ECHECK_TYPE:String
    Field X_CARD_NUM:String
    Field X_EXP_DATE:String
    Field X_CARD_CODE:String
    Field X_TRANS_ID:String
    Field X_AUTH_CODE:String
    Field X_PO_NUM:String
    Field X_TAX:String
    Field X_TAX_EXEMPT:String
    Field X_FREIGHT:String
    Field X_DUTY:String

    Function jc:AuthorizeNetData_S()
        If jinst = Null Then
            jinst = New AuthorizeNetData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.X_LOGIN = "x_login"
        Self.X_TRAN_KEY = "x_tran_key"
        Self.X_VERSION = "x_version"
        Self.X_TEST_REQUEST = "x_test_request"
        Self.X_RELAY_RESPONSE = "x_relay_response"
        Self.X_DUPLICATE_WINDOW = "x_duplicate_window"
        Self.X_FIRST_NAME = "x_first_name"
        Self.X_LAST_NAME = "x_last_name"
        Self.X_COMPANY = "x_company"
        Self.X_ADDRESS = "x_address"
        Self.X_CITY = "x_city"
        Self.X_STATE = "x_state"
        Self.X_ZIP = "x_zip"
        Self.X_COUNTRY = "x_country"
        Self.X_PHONE = "x_phone"
        Self.X_FAX = "x_fax"
        Self.X_CUST_ID = "x_cust_id"
        Self.X_CUSTOMER_IP = "x_customer_ip"
        Self.X_CUSTOMER_TAX_ID = "x_customer_tax_id"
        Self.X_EMAIL_CUSTOMER = "x_email_customer"
        Self.X_EMAIL = "x_email"
        Self.X_EMAIL_MERCHANT = "x_email_merchant"
        Self.X_INVOICE_NUM = "x_invoice_num"
        Self.X_DESCRIPTION = "x_description"
        Self.X_SHIP_TO_FIRST_NAME = "x_ship_to_first_name"
        Self.X_SHIP_TO_LAST_NAME = "x_ship_to_last_name"
        Self.X_SHIP_TO_COMPANY = "x_ship_to_company"
        Self.X_SHIP_TO_ADDRESS = "x_ship_to_address"
        Self.X_SHIP_TO_CITY = "x_ship_to_city"
        Self.X_SHIP_TO_STATE = "x_ship_to_state"
        Self.X_SHIP_TO_ZIP = "x_ship_to_zip"
        Self.X_SHIP_TO_COUNTRY = "x_ship_to_country"
        Self.X_AMOUNT = "x_amount"
        Self.X_CURRENCY_CODE = "x_currency_code"
        Self.X_METHOD = "x_method"
        Self.X_TYPE = "x_type"
        Self.X_RECURRING_BILLING = "x_recurring_billing"
        Self.X_BANK_ABA_CODE = "x_bank_aba_code"
        Self.X_BANK_ACCT_NUM = "x_bank_acct_num"
        Self.X_BANK_ACCT_TYPE = "x_bank_acct_type"
        Self.X_BANK_NAME = "x_bank_name"
        Self.X_BANK_ACCT_NAME = "x_bank_acct_name"
        Self.X_ECHECK_TYPE = "x_echeck_type"
        Self.X_CARD_NUM = "x_card_num"
        Self.X_EXP_DATE = "x_exp_date"
        Self.X_CARD_CODE = "x_card_code"
        Self.X_TRANS_ID = "x_trans_id"
        Self.X_AUTH_CODE = "x_auth_code"
        Self.X_PO_NUM = "x_po_num"
        Self.X_TAX = "x_tax"
        Self.X_TAX_EXEMPT = "x_tax_exempt"
        Self.X_FREIGHT = "x_freight"
        Self.X_DUTY = "x_duty"
    End Method
End Type

