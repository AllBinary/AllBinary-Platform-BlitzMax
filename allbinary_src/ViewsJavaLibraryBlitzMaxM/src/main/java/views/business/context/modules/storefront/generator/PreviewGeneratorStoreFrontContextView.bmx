' Generated Code Do Not Modify
' package views.business.context.modules.storefront.generator
' juses GeneratorStoreFrontContextView LogUtil TransformInfoInterface Exception TransformInfoHttpInterface TransformInfoData CommonSeps TransformInfosData LogConfigTypes LogConfigTypeFactory

Type PreviewGeneratorStoreFrontContextView Extends GeneratorStoreFrontContextView
    ' logUtil is the field of GeneratorStoreFrontContextView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PreviewGeneratorStoreFrontContextView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PreviewGeneratorStoreFrontContextView:PreviewGeneratorStoreFrontContextView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_GeneratorStoreFrontContextView(transformInfoInterface_l)
        Self.jfields_PreviewGeneratorStoreFrontContextView()
        Return Self
    End Method
    

    Method view:String()
        Try
            Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
            httpTransformInfoInterface.getPropertiesHashMap().put(TransformInfoData_S.getInstance().PARTIAL, CommonSeps_S.getInstance().SPACE + TransformInfosData_S.getInstance().PREVIEW)
            Return Self.view(TransformInfosData_S.getInstance().PREVIEW)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type PreviewGeneratorStoreFrontContextView_S
    Global jinst:PreviewGeneratorStoreFrontContextView_S

    Function jc:PreviewGeneratorStoreFrontContextView_S()
        If jinst = Null Then
            jinst = New PreviewGeneratorStoreFrontContextView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

