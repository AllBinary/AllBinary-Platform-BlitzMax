' Generated Code Do Not Modify
' package views.generic.user
' juses HttpStoreComponentView ValidationComponentInterface LogUtil UserInterface NewUserFactory TransformInfoInterface Exception UserEntityFactory LogConfigTypes LogConfigTypeFactory JBoolean StringMaker Document Node ValidationOnlyTempUtil

Type UpdateValidationUserView Extends HttpStoreComponentView Implements ValidationComponentInterface
    ' logUtil is the field of HttpStoreComponentView
    Field user_UpdateValidationUserView:UserInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpdateValidationUserView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UpdateValidationUserView:UpdateValidationUserView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_UpdateValidationUserView()
        Self.user_UpdateValidationUserView = NewUserFactory_S.getInstance(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If UserEntityFactory_S.getInstance().getUser(Self.user_UpdateValidationUserView.getUserName()) = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("User does not exist", Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            If Self.user_UpdateValidationUserView.isValid() = JBoolean_S.jc().FALSE_ Then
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
            If UserEntityFactory_S.getInstance().getUser(Self.user_UpdateValidationUserView.getUserName()) = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("User does not exist", Self, "validationInfo()")
                End If
                stringBuffer.append("Unable to update user that does not exist.<br />")
            End If
            If Self.user_UpdateValidationUserView.isValid() = JBoolean_S.jc().FALSE_ Then
                stringBuffer.append(Self.user_UpdateValidationUserView.validationInfo())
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
    

    Method view:String()
        Return ValidationOnlyTempUtil_S.getInstance().view(Self)
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type UpdateValidationUserView_S
    Global jinst:UpdateValidationUserView_S

    Function jc:UpdateValidationUserView_S()
        If jinst = Null Then
            jinst = New UpdateValidationUserView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

