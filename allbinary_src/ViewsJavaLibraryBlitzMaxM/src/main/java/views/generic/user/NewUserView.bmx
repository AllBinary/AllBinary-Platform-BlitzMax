' Generated Code Do Not Modify
' package views.generic.user
' juses UserView ValidationComponentInterface LogUtil NewUserFactory TransformInfoInterface Exception JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type NewUserView Extends UserView Implements ValidationComponentInterface
    ' logUtil is the field of UserView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NewUserView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NewUserView:NewUserView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_UserView(transformInfoInterface_l)
        Self.jfields_NewUserView()
        Self.user = NewUserFactory_S.getInstance()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Please Contact Administrator")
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

Type NewUserView_S
    Global jinst:NewUserView_S

    Function jc:NewUserView_S()
        If jinst = Null Then
            jinst = New NewUserView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

