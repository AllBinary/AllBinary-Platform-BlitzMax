' Generated Code Do Not Modify
' package org.allbinary.business.user.username
' juses LogUtil UserData HashMap LogConfigTypes LogConfigTypeFactory JBoolean Exception CommonStrings BooleanFactory StringValidationUtil StringUtil

Type UserName Extends JObject
    Field logUtil_t:LogUtil
    Field userName_UserName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserName()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UserName:UserName()
        Self.jfields_UserName()
        Return Self
    End Method
    

    Method jinit_UserName:UserName(hashMap_l:HashMap)
        Self.jfields_UserName()
        Self.userName_UserName = String(hashMap_l.get(UserData_S.jc().USERNAME))
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Return Self.isValid(Self.userName_UserName)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, "isUserNameValid()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method get:String()
        Return Self.userName_UserName
    End Method
    

    Method isValid:JBoolean(aUserName:String)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local booleanFactory_l:BooleanFactory = BooleanFactory_S.getInstance()
            Local valid:JBoolean = booleanFactory_l.TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VALIDATION) Then
                Self.logUtil_t.putF("UserName: " + aUserName, Self, commonStrings_l.IS_VALID)
            End If
            If (Not StringValidationUtil_S.getInstance().isValidRequired(aUserName, 5, UserData_S.jc().MAXLEN)) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VALIDATION) Then
                    Self.logUtil_t.putF("UserName is invalid", Self, commonStrings_l.IS_VALID)
                End If
                valid = booleanFactory_l.FALSE_
            End If
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, commonStrings_l.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
End Type

Type UserName_S
    Global jinst:UserName_S
    Field instance:UserName

    Function jc:UserName_S()
        If jinst = Null Then
            jinst = New UserName_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New UserName.jinit_UserName()
    End Method
    

    Function getInstance:UserName()
        Return UserName_S.jc().instance
    End Function
    

    Function getValidationInfo:String(aUserName:String)
        If (Not StringValidationUtil_S.getInstance().isValidRequired(aUserName, 5, UserData_S.jc().MAXLEN)) Then
            Return "Please enter a User Name with more than 5 characters.<br/>"
        End If
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Function
End Type

