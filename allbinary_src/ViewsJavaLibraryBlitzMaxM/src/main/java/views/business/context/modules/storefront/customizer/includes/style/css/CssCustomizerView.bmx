' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.style.css
' juses HttpStoreComponentView LogUtil ValidationInterface TransformInfoInterface Exception DomNodeInterface LogConfigTypes LogConfigTypeFactory

Type CssCustomizerView Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView
    Field styleValidationInterface:ValidationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssCustomizerView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CssCustomizerView:CssCustomizerView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_CssCustomizerView()
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self.styleValidationInterface))
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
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

Type CssCustomizerView_S
    Global jinst:CssCustomizerView_S

    Function jc:CssCustomizerView_S()
        If jinst = Null Then
            jinst = New CssCustomizerView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

