' Generated Code Do Not Modify
' package views.admin.user
' juses UsersView ValidationComponentInterface LogUtil TransformInfoHttpInterface UserRoleData UserRoleB UserRole UserEntityFactory TransformInfoInterface Exception JBoolean LogConfigTypes LogConfigTypeFactory Document Node

Type UsersValidationView Extends UsersView Implements ValidationComponentInterface
    ' logUtil is the field of UsersView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UsersValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UsersValidationView:UsersValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_UsersView(transformInfoInterface_l)
        Self.jfields_UsersValidationView()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
        Local role:String = String(httpTransformInfoInterface.getPropertiesHashMap().get(UserRoleData_S.jc().NAME))
        Local userRole_l:UserRole = UserRoleB_S.getRole(role)
        Self.userVector = UserEntityFactory_S.getInstance().getUsersWithRole(userRole_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If Self.userVector.size() > 0 Then
                Return JBoolean_S.jc().TRUE_
            Else
                Return JBoolean_S.jc().FALSE_
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Return "No Users"
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Getting Validation Info"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type UsersValidationView_S
    Global jinst:UsersValidationView_S

    Function jc:UsersValidationView_S()
        If jinst = Null Then
            jinst = New UsersValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

