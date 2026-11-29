' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
' juses

Type AuthorizeNetSimData Extends JObject
    

    Method jinit_AuthorizeNetSimData:AuthorizeNetSimData()
        Return Self
    End Method
End Type

Type AuthorizeNetSimData_S
    Global jinst:AuthorizeNetSimData_S
    Field X_FP_HASH:String
    Field X_FP_SEQUENCE:String
    Field X_FP_TIMESTAMP:String
    Field X_SHOW_FORM:String
    Field X_HEADER_HTML_PAYMENT_FORM:String
    Field X_FOOTER_HTML_PAYMENT_FORM:String
    Field X_HEADER_HTML_RECEIPT:String
    Field X_FOOTER_HTML_RECEIPT:String
    Field X_RECEIPT_LINK_TEXT:String
    Field X_RECEIPT_LINK_URL:String
    Field X_LOGO_URL:String
    Field X_BACKGROUND_URL:String
    Field X_COLOR_BACKGROUND:String
    Field X_COLOR_LINK:String
    Field X_COLOR_TEXT:String
    Field X_RELAY_URL:String

    Function jc:AuthorizeNetSimData_S()
        If jinst = Null Then
            jinst = New AuthorizeNetSimData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.X_FP_HASH = "x_fp_hash"
        Self.X_FP_SEQUENCE = "x_fp_sequence"
        Self.X_FP_TIMESTAMP = "x_fp_timestamp"
        Self.X_SHOW_FORM = "x_show_form"
        Self.X_HEADER_HTML_PAYMENT_FORM = "x_header_html_payment_form"
        Self.X_FOOTER_HTML_PAYMENT_FORM = "x_footer_html_payment_form"
        Self.X_HEADER_HTML_RECEIPT = "x_header_html_receipt"
        Self.X_FOOTER_HTML_RECEIPT = "x_footer_html_receipt"
        Self.X_RECEIPT_LINK_TEXT = "x_receipt_link_text"
        Self.X_RECEIPT_LINK_URL = "x_receipt_link_url"
        Self.X_LOGO_URL = "x_logo_url"
        Self.X_BACKGROUND_URL = "x_background_url"
        Self.X_COLOR_BACKGROUND = "x_color_background"
        Self.X_COLOR_LINK = "x_color_link"
        Self.X_COLOR_TEXT = "x_color_text"
        Self.X_RELAY_URL = "x_relay_url"
    End Method
End Type

