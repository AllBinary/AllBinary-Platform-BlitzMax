' Generated Code Do Not Modify
' package views
' juses TransformInterface LogUtil CommonStrings ServiceClientInformationInterfaceFactory AbeClientInformationInterface TransformInfoInterface TransformDocumentInterface LogConfigTypes LogConfigTypeFactory TransformDocumentFactory Exception Document Node XmlDocumentHelper TransformInfoCustomUriTransformer

Type CustomUriTransformView Extends JObject Implements TransformInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field abeClientInformation:AbeClientInformationInterface
    Field transformInfoInterface_CustomUriTransformView_t:TransformInfoInterface
    Field transformDocumentInterface_CustomUriTransformView_t:TransformDocumentInterface
    Field NO_TYPE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomUriTransformView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.abeClientInformation = ServiceClientInformationInterfaceFactory_S.getInstance()
        Self.NO_TYPE = 0
    End Method
    

    Method jinit_CustomUriTransformView:CustomUriTransformView(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_CustomUriTransformView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.setTransformInfoInterface(transformInfoInterface_l)
        Self.setTransformDocumentInterface(TransformDocumentFactory_S.getInstance())
        Return Self
    End Method
    

    Method getTypeId:Int()
        Return Self.NO_TYPE
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Self.transformInfoInterface_CustomUriTransformView_t
    End Method
    

    Method setTransformInfoInterface(transformInfoInterface_l:TransformInfoInterface)
        Self.transformInfoInterface_CustomUriTransformView_t = transformInfoInterface_l
    End Method
    

    Method getTransformDocumentInterface:TransformDocumentInterface()
        Return Self.transformDocumentInterface_CustomUriTransformView_t
    End Method
    

    Method setTransformDocumentInterface(transformDocumentInterface_l:TransformDocumentInterface)
        Self.transformDocumentInterface_CustomUriTransformView_t = transformDocumentInterface_l
    End Method
    

    Method toXmlDoc:Document()
        Return Self.transformDocumentInterface_CustomUriTransformView_t.getDoc()
    End Method
    

    Method getDoc:Document()
        Local document_l:Document = Self.getTransformInfoInterface().getDataDocument()
        Local dataNode:Node = Self.getTransformDocumentInterface().getDoc().importNode(document_l.getFirstChild(), True)
        If dataNode <> Null Then
            Self.getTransformDocumentInterface().getBaseNode().appendChild(dataNode)
        End If
        Return Self.getTransformDocumentInterface().getDoc()
    End Method
    

    Method view:String()
        Try
            Local success:String = XmlDocumentHelper_S.toString(Self.getDoc())
            Local result:String = New TransformInfoCustomUriTransformer.jinit_TransformInfoCustomUriTransformer(Self.abeClientInformation, Self.getTransformInfoInterface()).translate(success)
            Return result
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type CustomUriTransformView_S
    Global jinst:CustomUriTransformView_S

    Function jc:CustomUriTransformView_S()
        If jinst = Null Then
            jinst = New CustomUriTransformView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

