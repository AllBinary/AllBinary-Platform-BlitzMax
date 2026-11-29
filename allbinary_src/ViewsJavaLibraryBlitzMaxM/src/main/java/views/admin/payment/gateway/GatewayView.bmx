' Generated Code Do Not Modify
' package views.admin.payment.gateway
' juses PaymentGatewayViewAbstract LogUtil TransformInfoInterface StringValidationUtil HttpServletRequest PaymentGatewayEntityFactory BasicPaymentTypeUtil PaymentGatewayInterface PaymentGatewayComponent LogConfigTypes LogConfigTypeFactory Exception

Type GatewayView Extends PaymentGatewayViewAbstract
    ' logUtil is the field of TransformInfoHttpComposite

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GatewayView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GatewayView:GatewayView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_PaymentGatewayViewAbstract(transformInfoInterface_l)
        Self.jfields_GatewayView()
        Return Self
    End Method
    

    Method getFormData(request:HttpServletRequest)
        Super.getFormData(request)
        If StringValidationUtil_S.getInstance().isEmpty(Self.getPaymentGatewayPrimaryKey().getName()) Then
            Self.getPaymentGatewayPrimaryKey().setName(Self.getWeblisketSession().getPaymentMethod())
        End If
    End Method
    

    Method view:String()
        Try
            Local paymentGatewayInterface_l:PaymentGatewayInterface = PaymentGatewayEntityFactory_S.getInstance().getPaymentGatewayInterface(Self.getPaymentGatewayPrimaryKey().getStoreName(), BasicPaymentTypeUtil_S.getInstance().get(Self.getPaymentGatewayPrimaryKey().getName()))
            Return New PaymentGatewayComponent.jinit_PaymentGatewayComponent(Self.getTransformInfoInterface(), paymentGatewayInterface_l).view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "edit()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type GatewayView_S
    Global jinst:GatewayView_S

    Function jc:GatewayView_S()
        If jinst = Null Then
            jinst = New GatewayView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

