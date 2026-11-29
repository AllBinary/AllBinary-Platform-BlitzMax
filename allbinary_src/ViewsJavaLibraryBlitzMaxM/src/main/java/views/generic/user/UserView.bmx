' Generated Code Do Not Modify
' package views.generic.user
' juses HttpStoreComponentView LogUtil UserInterface TransformInfoInterface Exception UserDomNode DomNodeInterface LogConfigTypes LogConfigTypeFactory

Type UserView Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView
    Field user:UserInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UserView:UserView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_UserView()
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(New UserDomNode.jinit_UserDomNode(Self.user)))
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

Type UserView_S
    Global jinst:UserView_S

    Function jc:UserView_S()
        If jinst = Null Then
            jinst = New UserView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

