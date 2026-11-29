' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.generic.page
' juses HttpStoreComponentView LogUtil LogConfigTypes LogConfigTypeFactory TransformInfoInterface Exception

Type PageView Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PageView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PageView:PageView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_PageView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method view:String()
        Try
            Return Super.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type PageView_S
    Global jinst:PageView_S

    Function jc:PageView_S()
        If jinst = Null Then
            jinst = New PageView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

