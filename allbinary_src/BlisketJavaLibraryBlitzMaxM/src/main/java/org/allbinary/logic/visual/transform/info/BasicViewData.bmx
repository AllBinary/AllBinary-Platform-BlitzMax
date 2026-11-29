' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses

Type BasicViewData Extends JObject
    Field GENERICDIR:String
    Field USERDIR:String
    Field ADDRESSDIR:String
    Field BILLINGADDRESSDIR:String
    Field SHIPPINGADDRESSDIR:String
    Field COMMERCEDIR:String
    Field INVENTORYDIR:String
    Field BASKETDIR:String
    Field ITEMDIR:String
    Field MONEYDIR:String
    Field SHIPPINGDIR:String
    Field ORDERDIR:String
    Field ORDEREMAILDIR:String
    Field ORDERHISTORYDIR:String
    Field ORDERREVIEWDIR:String
    Field PAYMENTDIR:String
    Field GENERATIONDIR:String
    Field PRODUCTSDIR:String
    Field IGNOREXMLXSL:String
    Field REVIEWORDERVIEWXSL:String
    Field ORDERVIEWXSL:String
    Field INVENTORYXSL:String
    Field BASKETXSL:String
    Field CHECKOUTBASKETXSL:String
    Field MINIBASKETXSL:String
    Field BILLINGADDRESSCHANGEFORMXSL:String
    Field BILLINGADDRESSINPUTFORMXSL:String
    Field BILLINGADDRESSVIEWXSL:String
    Field SHIPPINGADDRESSCHANGEFORMXSL:String
    Field SHIPPINGADDRESSINPUTFORMXSL:String
    Field SHIPPINGADDRESSVIEWXSL:String
    Field NEWTAXADDRESSXSL:String
    Field EDITTAXADDRESSXSL:String
    Field SHIPPINGMETHODSXSL:String
    Field ORDERCUSTOMEREMAILVIEWXSL:String
    Field ORDERMANAGEREMAILVIEWXSL:String
    Field EDITCUSTOMERXSL:String
    Field ORDERHISTORYXSL:String
    Field PAYMENTVIEWXSL:String
    Field SUMMARYXSL:String
    Field PAYMENTGATEWAYOPTIONSXSL:String
    Field MAKEPAYMENTVIEWXSL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicViewData()
        Self.GENERICDIR = "generic/"
        Self.USERDIR = Self.GENERICDIR + "user/"
        Self.ADDRESSDIR = Self.USERDIR + "address/"
        Self.BILLINGADDRESSDIR = Self.ADDRESSDIR + "billing/"
        Self.SHIPPINGADDRESSDIR = Self.ADDRESSDIR + "shipping/"
        Self.COMMERCEDIR = Self.USERDIR + "commerce/"
        Self.INVENTORYDIR = Self.COMMERCEDIR + "inventory/"
        Self.BASKETDIR = Self.INVENTORYDIR + "basket/"
        Self.ITEMDIR = Self.INVENTORYDIR + "item/"
        Self.MONEYDIR = Self.COMMERCEDIR + "money/"
        Self.SHIPPINGDIR = Self.COMMERCEDIR + "shipping/"
        Self.ORDERDIR = Self.INVENTORYDIR + "order/"
        Self.ORDEREMAILDIR = Self.ORDERDIR + "email/"
        Self.ORDERHISTORYDIR = Self.ORDERDIR + "history/"
        Self.ORDERREVIEWDIR = Self.ORDERDIR + "review/"
        Self.PAYMENTDIR = Self.MONEYDIR + "payment/"
        Self.GENERATIONDIR = Self.GENERICDIR + "generation/"
        Self.PRODUCTSDIR = Self.GENERICDIR + "products/"
        Self.IGNOREXMLXSL = Self.GENERICDIR + "ignoreXmlView.xsl"
        Self.REVIEWORDERVIEWXSL = Self.ORDERREVIEWDIR + "reviewOrderView.xsl"
        Self.ORDERVIEWXSL = Self.REVIEWORDERVIEWXSL
        Self.INVENTORYXSL = Self.INVENTORYDIR + "inventory.xsl"
        Self.BASKETXSL = Self.BASKETDIR + "basket.xsl"
        Self.CHECKOUTBASKETXSL = Self.BASKETDIR + "staticBasket.xsl"
        Self.MINIBASKETXSL = Self.BASKETDIR + "miniBasket.xsl"
        Self.BILLINGADDRESSCHANGEFORMXSL = Self.BILLINGADDRESSDIR + "billingAddressChangeForm.xsl"
        Self.BILLINGADDRESSINPUTFORMXSL = Self.BILLINGADDRESSDIR + "billingAddressInputForm.xsl"
        Self.BILLINGADDRESSVIEWXSL = Self.BILLINGADDRESSDIR + "billingAddressView.xsl"
        Self.SHIPPINGADDRESSCHANGEFORMXSL = Self.SHIPPINGADDRESSDIR + "shippingAddressChangeForm.xsl"
        Self.SHIPPINGADDRESSINPUTFORMXSL = Self.SHIPPINGADDRESSDIR + "shippingAddressInputForm.xsl"
        Self.SHIPPINGADDRESSVIEWXSL = Self.SHIPPINGADDRESSDIR + "shippingAddressView.xsl"
        Self.NEWTAXADDRESSXSL = Self.SHIPPINGADDRESSDIR + "newTaxAddressView.xsl"
        Self.EDITTAXADDRESSXSL = Self.SHIPPINGADDRESSDIR + "editTaxAddressView.xsl"
        Self.SHIPPINGMETHODSXSL = Self.SHIPPINGDIR + "shippingMethods.xsl"
        Self.ORDERCUSTOMEREMAILVIEWXSL = Self.ORDEREMAILDIR + "orderCustomerEmailView.xsl"
        Self.ORDERMANAGEREMAILVIEWXSL = Self.ORDEREMAILDIR + "orderManagerEmailView.xsl"
        Self.EDITCUSTOMERXSL = Self.USERDIR + "editCustomerInputForm.xsl"
        Self.ORDERHISTORYXSL = Self.ORDERHISTORYDIR + "orderHistory.xsl"
        Self.PAYMENTVIEWXSL = Self.PAYMENTDIR + "paymentView.xsl"
        Self.SUMMARYXSL = Self.ITEMDIR + "summary/summary.xsl"
        Self.PAYMENTGATEWAYOPTIONSXSL = Self.PAYMENTDIR + "paymentGatewayOptions.xsl"
        Self.MAKEPAYMENTVIEWXSL = (Self.PAYMENTDIR + "invoice/") + "makePayment.xsl"
    End Method
    

    Method jinit_BasicViewData:BasicViewData()
        Self.jfields_BasicViewData()
        Return Self
    End Method
End Type

Type BasicViewData_S
    Global jinst:BasicViewData_S
    Field instance:BasicViewData

    Function jc:BasicViewData_S()
        If jinst = Null Then
            jinst = New BasicViewData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicViewData.jinit_BasicViewData()
    End Method
    

    Function getInstance:BasicViewData()
        Return BasicViewData_S.jc().instance
    End Function
End Type

