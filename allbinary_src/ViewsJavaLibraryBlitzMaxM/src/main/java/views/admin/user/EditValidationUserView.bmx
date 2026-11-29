' Generated Code Do Not Modify
' package views.admin.user
' juses UserView ValidationComponentInterface LogUtil HttpServletRequest RequestParams HashMap UserName TransformInfoInterface Exception JBoolean UserEntityFactory LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type EditValidationUserView Extends UserView Implements ValidationComponentInterface
    ' logUtil is the field of UserView
    Field userName_EditValidationUserView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EditValidationUserView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_EditValidationUserView:EditValidationUserView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_UserView(transformInfoInterface_l)
        Self.jfields_EditValidationUserView()
        Local httpServletRequest_l:HttpServletRequest = HttpServletRequest(Self.getPageContext().getRequest())
        Local hashMap_l:HashMap = New RequestParams.jinit_RequestParams(httpServletRequest_l).toHashMap()
        Self.userName_EditValidationUserView = New UserName.jinit_UserName(hashMap_l).get()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If UserName_S.getInstance().isValid(Self.userName_EditValidationUserView) = JBoolean_S.jc().TRUE_ Then
                Self.user = UserEntityFactory_S.getInstance().getUser(Self.userName_EditValidationUserView)
                If Self.user = Null Then
                    Return JBoolean_S.jc().FALSE_
                End If
            Else
                Return JBoolean_S.jc().FALSE_
            End If
            Return Self.user.isValid()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If UserName_S.getInstance().isValid(Self.userName_EditValidationUserView) = JBoolean_S.jc().TRUE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("User Name is valid", Self, "validationInfo()")
                End If
                Self.user = UserEntityFactory_S.getInstance().getUser(Self.userName_EditValidationUserView)
                If Self.user = Null Then
                    stringBuffer.append("User does not exist.<br />")
                    Return stringBuffer.toString()
                End If
            Else
                stringBuffer.append("User Name is not valid.<br />")
                Return stringBuffer.toString()
            End If
            If Self.user.isValid() = JBoolean_S.jc().FALSE_ Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("User exists but is invalid - Probably manually modified", Self, "validationInfo()")
                End If
                stringBuffer.append("User data is not valid - Please call administrator.<br />")
                stringBuffer.append(Self.user.validationInfo())
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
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

Type EditValidationUserView_S
    Global jinst:EditValidationUserView_S

    Function jc:EditValidationUserView_S()
        If jinst = Null Then
            jinst = New EditValidationUserView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

