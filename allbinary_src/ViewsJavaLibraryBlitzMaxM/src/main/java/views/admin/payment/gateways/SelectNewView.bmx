' Generated Code Do Not Modify
' package views.admin.payment.gateways
' juses PaymentGatewayViewAbstract LogUtil TransformInfoInterface Exception PaymentGatewayEntityFactory PaymentGatewayEntityInterface BasicArrayList BasicPaymentTypeUtil PaymentGatewaysView LogConfigTypes LogConfigTypeFactory

Type SelectNewView Extends PaymentGatewayViewAbstract
    ' logUtil is the field of TransformInfoHttpComposite

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SelectNewView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_SelectNewView:SelectNewView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_PaymentGatewayViewAbstract(transformInfoInterface_l)
        Self.jfields_SelectNewView()
        Return Self
    End Method
    

    Method view:String()
        Try
            Local paymentGatewayEntityInterface_l:PaymentGatewayEntityInterface = PaymentGatewayEntityFactory_S.getInstance()
            Local existingGateways:BasicArrayList = paymentGatewayEntityInterface_l.findPaymentTypeVectorByStore(Self.getPaymentGatewayPrimaryKey().getStoreName())
            Local allGatewaysLessExisting:BasicArrayList = BasicPaymentTypeUtil_S.getInstance().difference(existingGateways)
            Return New PaymentGatewaysView.jinit_PaymentGatewaysView(Self.getTransformInfoInterface(), allGatewaysLessExisting).view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type SelectNewView_S
    Global jinst:SelectNewView_S

    Function jc:SelectNewView_S()
        If jinst = Null Then
            jinst = New SelectNewView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

