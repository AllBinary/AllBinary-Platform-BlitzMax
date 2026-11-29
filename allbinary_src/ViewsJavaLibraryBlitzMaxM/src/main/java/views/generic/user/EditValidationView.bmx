' Generated Code Do Not Modify
' package views.generic.user
' juses UserView ValidationComponentInterface LogUtil TransformInfoInterface Exception UserName JBoolean LogConfigTypes LogConfigTypeFactory UserEntityFactory StringMaker Document Node

Type EditValidationView Extends UserView Implements ValidationComponentInterface
    ' logUtil is the field of UserView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EditValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_EditValidationView:EditValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_UserView(transformInfoInterface_l)
        Self.jfields_EditValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If UserName_S.getInstance().isValid(Self.getWeblisketSession().getUserName()) = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Failed to validate username", Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Self.user = UserEntityFactory_S.getInstance().getUser(Self.getWeblisketSession().getUserName())
            If Self.user = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("User does not exist", Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            If Self.user.isValid() = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("User exists but is invalid - Probably manually modified", Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Return JBoolean_S.jc().TRUE_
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
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If UserName_S.getInstance().isValid(Self.getWeblisketSession().getUserName()) = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Failed to validate username", Self, "validationInfo()")
                End If
                stringBuffer.append("Session User Name is not valid - Your session data has been logged!")
            End If
            If Self.user = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("User does not exist", Self, Self.commonStrings_t.IS_VALID)
                End If
                stringBuffer.append("User profile does not exist - Your session data has been logged!")
            End If
            If Self.user.isValid() = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("User exists but is invalid - Probably manually modified", Self, Self.commonStrings_t.IS_VALID)
                End If
                stringBuffer.append(Self.user.validationInfo())
            End If
            Return stringBuffer.toString()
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

Type EditValidationView_S
    Global jinst:EditValidationView_S

    Function jc:EditValidationView_S()
        If jinst = Null Then
            jinst = New EditValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

