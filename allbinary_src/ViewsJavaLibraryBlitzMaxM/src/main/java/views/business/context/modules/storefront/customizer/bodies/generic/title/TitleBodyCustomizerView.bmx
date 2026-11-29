' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.bodies.generic.title
' juses HttpStoreComponentView DomNodeInterface LogUtil TitleBodyValidation TransformInfoInterface Exception TransformTemplateCustomizerUtil StringValidationUtil ModDomHelper PageData Node Document XmlDocumentHelper StoreTransformer StringEscapeUtils LogConfigTypes LogConfigTypeFactory

Type TitleBodyCustomizerView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field titleBody:TitleBodyValidation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleBodyCustomizerView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TitleBodyCustomizerView:TitleBodyCustomizerView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_TitleBodyCustomizerView()
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self.titleBody))
        Self.addDomNodeInterface(DomNodeInterface(Self))
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local pageName:String = TransformTemplateCustomizerUtil_S.getInstance().getPageNameHack(Self.getTransformInfoInterface().getName(), Self.getWeblisketSession().getStoreName())
        If StringValidationUtil_S.getInstance().isEmpty(pageName) Then
            pageName = TitleBodyCustomizerView_S.jc().NAME
        End If
        Return ModDomHelper_S.createNameValueNodes(document_l, PageData_S.getInstance().NAME, pageName)
    End Method
    

    Method view:String()
        Try
            Local success:String = XmlDocumentHelper_S.toString(Self.getDoc())
            Local result:String = New StoreTransformer.jinit_StoreTransformer(Self.abeClientInformation, Self.getTransformInfoInterface()).translate(success)
            Return StringEscapeUtils_S.unescapeHtml3(result)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type TitleBodyCustomizerView_S
    Global jinst:TitleBodyCustomizerView_S
    Field NAME:String

    Function jc:TitleBodyCustomizerView_S()
        If jinst = Null Then
            jinst = New TitleBodyCustomizerView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "None"
    End Method
End Type

