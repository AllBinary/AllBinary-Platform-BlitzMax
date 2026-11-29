' Generated Code Do Not Modify
' package views
' juses TransformInfoHttpComposite TransformInterface LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface BasicArrayList TransformDocumentInterface LogConfigTypes LogConfigTypeFactory BasicArrayListD TransformHttpRequestDocumentFactory TransformInfoInterface Exception DomNodeInterface Document DomNodeHelper Node XmlDocumentHelper BasicTransformer

Type HttpComponentView Extends TransformInfoHttpComposite Implements TransformInterface
    ' logUtil is the field of TransformInfoHttpComposite
    Field abeClientInformation:AbeClientInformationInterface
    Field domNodeInterfaceVector_HttpComponentView:BasicArrayList
    Field transformDocumentInterface_HttpComponentView_t:TransformDocumentInterface
    Field NO_TYPE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HttpComponentView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation = ServiceClientInformationInterfaceFactory_S.getInstance()
        Self.NO_TYPE = 0
    End Method
    

    Method jinit_HttpComponentView:HttpComponentView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TransformInfoHttpComposite(transformInfoInterface_l)
        Self.jfields_HttpComponentView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.domNodeInterfaceVector_HttpComponentView = New BasicArrayListD.jinit_BasicArrayListD()
        Self.setTransformDocumentInterface(TransformHttpRequestDocumentFactory_S.getInstance(Self.getPageContext(), Self.getWeblisketSession()))
        Return Self
    End Method
    

    Method getTypeId:Int()
        Return Self.NO_TYPE
    End Method
    

    Method getTransformDocumentInterface:TransformDocumentInterface()
        Return Self.transformDocumentInterface_HttpComponentView_t
    End Method
    

    Method setTransformDocumentInterface(transformDocumentInterface_l:TransformDocumentInterface)
        Self.transformDocumentInterface_HttpComponentView_t = transformDocumentInterface_l
    End Method
    

    Method addDomNodeInterface(domNodeInterface_l:DomNodeInterface)
        Self.domNodeInterfaceVector_HttpComponentView.add(domNodeInterface_l)
    End Method
    

    Method toXmlDoc:Document()
        Try
            Local size:Int = Self.domNodeInterfaceVector_HttpComponentView.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local domNodeInterface_l:DomNodeInterface = DomNodeInterface(Self.domNodeInterfaceVector_HttpComponentView.get(index))
                Self.transformDocumentInterface_HttpComponentView_t.getBaseNode().appendChild(domNodeInterface_l.toXmlNode(Self.transformDocumentInterface_HttpComponentView_t.getDoc()))
                    index :+ 1
                Wend
            End If
            Return Self.getTransformDocumentInterface().getDoc()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlDoc()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getDoc:Document()
        Local document_l:Document = Self.getTransformInfoInterface().getDataDocument()
        Local node_l:Node = DomNodeHelper_S.getFirstChildElement(document_l)
        If node_l <> Null Then
            Local dataNode:Node = Self.getTransformDocumentInterface().getDoc().importNode(node_l, True)
            If dataNode <> Null Then
                Self.getTransformDocumentInterface().getBaseNode().appendChild(dataNode)
            End If
        End If
        Return Self.getTransformDocumentInterface().getDoc()
    End Method
    

    Method view:String()
        Try
            Self.toXmlDoc()
            Local success:String = XmlDocumentHelper_S.toString(Self.getDoc())
            Local result:String = New BasicTransformer.jinit_BasicTransformer(Self.abeClientInformation, Self.getTransformInfoInterface()).translate(success)
            Return result
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type HttpComponentView_S
    Global jinst:HttpComponentView_S

    Function jc:HttpComponentView_S()
        If jinst = Null Then
            jinst = New HttpComponentView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

