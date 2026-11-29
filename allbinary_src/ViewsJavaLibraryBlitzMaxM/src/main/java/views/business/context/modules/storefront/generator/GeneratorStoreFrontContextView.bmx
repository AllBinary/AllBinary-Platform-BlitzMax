' Generated Code Do Not Modify
' package views.business.context.modules.storefront.generator
' juses HttpStoreComponentView LogUtil LogConfigTypes LogConfigTypeFactory TransformInfoInterface Exception TransformsGeneratorUtil StringUtil TransformInfosData

Type GeneratorStoreFrontContextView Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeneratorStoreFrontContextView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GeneratorStoreFrontContextView:GeneratorStoreFrontContextView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_GeneratorStoreFrontContextView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method view:String(group:String)
        Local result:String = TransformsGeneratorUtil_S.getInstance().generateComponentsFromObjectConfig(Self.abeClientInformation, Self.getTransformInfoInterface(), group)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPEXTRAOUTPUT) Then
            Return result
        Else
            Return StringUtil_S.getInstance().EMPTY_STRING
        End If
        Return ""
    End Method
    

    Method view:String()
        Try
            Return Self.view(TransformInfosData_S.getInstance().ALL)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type GeneratorStoreFrontContextView_S
    Global jinst:GeneratorStoreFrontContextView_S

    Function jc:GeneratorStoreFrontContextView_S()
        If jinst = Null Then
            jinst = New GeneratorStoreFrontContextView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

