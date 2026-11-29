' Generated Code Do Not Modify
' package views.admin.payment.gateways
' juses PaymentGatewayViewAbstract LogUtil TransformInfoInterface PaymentGatewayEntityFactory PaymentGatewayEntityInterface BasicArrayList PaymentGatewaysView LogConfigTypes LogConfigTypeFactory Exception

Type SelectExistingView Extends PaymentGatewayViewAbstract
    ' logUtil is the field of TransformInfoHttpComposite

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SelectExistingView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_SelectExistingView:SelectExistingView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_PaymentGatewayViewAbstract(transformInfoInterface_l)
        Self.jfields_SelectExistingView()
        Return Self
    End Method
    

    Method view:String()
        Try
            Local paymentGatewayEntityInterface_l:PaymentGatewayEntityInterface = PaymentGatewayEntityFactory_S.getInstance()
            Local existingGateways:BasicArrayList = paymentGatewayEntityInterface_l.findPaymentTypeVectorByStore(Self.getPaymentGatewayPrimaryKey().getStoreName())
            Return New PaymentGatewaysView.jinit_PaymentGatewaysView(Self.getTransformInfoInterface(), existingGateways).view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type SelectExistingView_S
    Global jinst:SelectExistingView_S

    Function jc:SelectExistingView_S()
        If jinst = Null Then
            jinst = New SelectExistingView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

