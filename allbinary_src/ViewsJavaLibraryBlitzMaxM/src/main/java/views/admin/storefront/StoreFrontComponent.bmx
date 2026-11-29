' Generated Code Do Not Modify
' package views.admin.storefront
' juses HttpStoreComponentView LogUtil StoreFrontInterface StoreFront HttpServletRequest TransformInfoInterface Exception LogConfigTypes LogConfigTypeFactory

Type StoreFrontComponent Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView
    Field newStoreFrontInterface:StoreFrontInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontComponent()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreFrontComponent:StoreFrontComponent(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_StoreFrontComponent()
        Self.newStoreFrontInterface = StoreFrontInterface(New StoreFront.jinit_StoreFront(HttpServletRequest(Self.getPageContext().getRequest())))
        If Self.newStoreFrontInterface.getName() = Null Then
            Self.newStoreFrontInterface.setName(Self.getWeblisketSession().getStoreName())
        End If
        Return Self
    End Method
    

    Method view:String()
        Try
            Return Super.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type StoreFrontComponent_S
    Global jinst:StoreFrontComponent_S

    Function jc:StoreFrontComponent_S()
        If jinst = Null Then
            jinst = New StoreFrontComponent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

