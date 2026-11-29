' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.style.theme
' juses HttpStoreComponentView LogUtil ValidationInterface TransformInfoInterface Exception DomNodeInterface LogConfigTypes LogConfigTypeFactory

Type ThemeCustomizerView Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView
    Field validationInterface_t:ValidationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThemeCustomizerView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ThemeCustomizerView:ThemeCustomizerView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_ThemeCustomizerView()
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self.validationInterface_t))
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

Type ThemeCustomizerView_S
    Global jinst:ThemeCustomizerView_S

    Function jc:ThemeCustomizerView_S()
        If jinst = Null Then
            jinst = New ThemeCustomizerView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

