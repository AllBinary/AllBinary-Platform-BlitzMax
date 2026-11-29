' Generated Code Do Not Modify
' package views.admin.workflow
' juses HttpStoreComponentView DomNodeInterface LogUtil BasicArrayList WorkFlowEntityFactory TransformInfoInterface Exception LicensingException LogConfigTypes LogConfigTypeFactory WorkFlowData Node WorkFlowInterface Document

Type WorkFlowsView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field workFlowsVector_WorkFlowsView:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowsView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_WorkFlowsView:WorkFlowsView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_WorkFlowsView()
        Self.workFlowsVector_WorkFlowsView = WorkFlowEntityFactory_S.getInstance().create2().get(Self.getWeblisketSession().getStoreName())
        Return Self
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
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local node_l:Node = document_l.createElement(WorkFlowData_S.getInstance().WORKFLOWS)
            Local size:Int = Self.workFlowsVector_WorkFlowsView.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local workFlowInterface_l:WorkFlowInterface = WorkFlowInterface(Self.workFlowsVector_WorkFlowsView.get(index))
                    index :+ 1
                Wend
            End If
            Return node_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlNode()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type WorkFlowsView_S
    Global jinst:WorkFlowsView_S

    Function jc:WorkFlowsView_S()
        If jinst = Null Then
            jinst = New WorkFlowsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

