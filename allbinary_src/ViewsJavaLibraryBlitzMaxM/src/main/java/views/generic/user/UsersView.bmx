' Generated Code Do Not Modify
' package views.generic.user
' juses HttpStoreComponentView DomNodeInterface LogUtil BasicArrayList TransformInfoInterface Exception UsersData Node User UserDomNode LogConfigTypes LogConfigTypeFactory Document

Type UsersView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field userVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UsersView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UsersView:UsersView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_UsersView()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local usersNode:Node = document_l.createElement(UsersData_S.jc().NAME)
            Local size:Int = Self.userVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local userInterface:User = User(Self.userVector.get(index))
                If userInterface <> Null Then
                    Local node_l:Node = New UserDomNode.jinit_UserDomNode(userInterface).toXmlNode(document_l)
                    usersNode.appendChild(node_l)
                Else
                    Self.logUtil_t.putF("UserHelper", Self, "toXmlNode")
                End If
                    index :+ 1
                Wend
            End If
            Return usersNode
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "toXmlNode", e)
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

Type UsersView_S
    Global jinst:UsersView_S

    Function jc:UsersView_S()
        If jinst = Null Then
            jinst = New UsersView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

