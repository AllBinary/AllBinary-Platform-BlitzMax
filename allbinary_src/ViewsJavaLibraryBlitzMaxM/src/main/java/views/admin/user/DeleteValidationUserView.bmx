' Generated Code Do Not Modify
' package views.admin.user
' juses UserView ValidationComponentInterface LogUtil HttpServletRequest RequestParams HashMap UserName LogConfigTypes LogConfigTypeFactory TransformInfoInterface Exception JBoolean UserEntityFactory StringMaker Document Node

Type DeleteValidationUserView Extends UserView Implements ValidationComponentInterface
    ' logUtil is the field of UserView
    Field userName_DeleteValidationUserView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DeleteValidationUserView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DeleteValidationUserView:DeleteValidationUserView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_UserView(transformInfoInterface_l)
        Self.jfields_DeleteValidationUserView()
        Local httpServletRequest_l:HttpServletRequest = HttpServletRequest(Self.getPageContext().getRequest())
        Local hashMap_l:HashMap = New RequestParams.jinit_RequestParams(httpServletRequest_l).toHashMap()
        Self.userName_DeleteValidationUserView = New UserName.jinit_UserName(hashMap_l).get()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("User Name: " + Self.userName_DeleteValidationUserView, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If UserName_S.getInstance().isValid(Self.userName_DeleteValidationUserView) = JBoolean_S.jc().TRUE_ Then
                Self.user = UserEntityFactory_S.getInstance().getUser(Self.userName_DeleteValidationUserView)
                If Self.user = Null Then
                    Return JBoolean_S.jc().FALSE_
                End If
            Else
                Return JBoolean_S.jc().FALSE_
            End If
            Return JBoolean_S.jc().TRUE_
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
            If UserName_S.getInstance().isValid(Self.userName_DeleteValidationUserView) = JBoolean_S.jc().TRUE_ Then
                Self.user = UserEntityFactory_S.getInstance().getUser(Self.userName_DeleteValidationUserView)
                If Self.user = Null Then
                    stringBuffer.append("User does not exist.<br />")
                End If
            Else
                stringBuffer.append("User Name is not valid.<br />")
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

Type DeleteValidationUserView_S
    Global jinst:DeleteValidationUserView_S

    Function jc:DeleteValidationUserView_S()
        If jinst = Null Then
            jinst = New DeleteValidationUserView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

