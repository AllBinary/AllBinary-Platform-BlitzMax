' Generated Code Do Not Modify
' package views.admin.workflow
' juses HttpStoreComponentView DomNodeInterface LogUtil WorkFlowInterface TransformInfoInterface Exception LogConfigTypes LogConfigTypeFactory Node Document

Type WorkFlowView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field workFlowInterface_t:WorkFlowInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_WorkFlowView:WorkFlowView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_WorkFlowView()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Return Null
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlNode()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self))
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

Type WorkFlowView_S
    Global jinst:WorkFlowView_S

    Function jc:WorkFlowView_S()
        If jinst = Null Then
            jinst = New WorkFlowView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

