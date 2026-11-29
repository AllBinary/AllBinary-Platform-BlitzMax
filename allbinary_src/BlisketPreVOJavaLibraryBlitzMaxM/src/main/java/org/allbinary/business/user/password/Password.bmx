' Generated Code Do Not Modify
' package org.allbinary.business.user.password
' juses LogUtil CommonStrings JBoolean LogConfigTypes LogConfigTypeFactory StringValidationUtil UserData Exception StringUtil JRandom SuperCrypt BasicArrayListD BasicArrayList JInteger StdUtil HashMap EntryData

Type Password Extends JObject
    Field logUtil_t:LogUtil
    Field password_Password:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Password()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_Password:Password(password_l:String)
        Self.jfields_Password()
        Self.password_Password = password_l
        Return Self
    End Method
    

    Method set(value:String)
        Self.password_Password = value
    End Method
    

    Method get:String()
        Return Self.password_Password
    End Method
    

    Method isValid:JBoolean()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VALIDATION) Then
                Self.logUtil_t.putF("Password: " + Self.password_Password, Self, commonStrings_l.IS_VALID)
            End If
            If (Not StringValidationUtil_S.getInstance().isValidRequired(Self.password_Password, 6, UserData_S.jc().MAXLEN)) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VALIDATION) Then
                    Self.logUtil_t.putF("Password is invalid", Self, commonStrings_l.IS_VALID)
                End If
                valid = JBoolean_S.jc().FALSE_
            End If
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VALIDATIONERROR) Then
                Self.logUtil_t.put("Failed to validate form", "Password", commonStrings_l.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method getValidationInfo:String()
        If (Not StringValidationUtil_S.getInstance().isValidRequired(Self.password_Password, 6, UserData_S.jc().MAXLEN)) Then
            Return "Please enter a Password with more than 6 characters.<br />"
        End If
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Return stringUtil_l.EMPTY_STRING
    End Method
    

    Method toVector:BasicArrayList(secret:String)
        Self.password_Password = StringUtil_S.getInstance().getNonNull(Self.password_Password)
        Local random_l:Int = New JRandom.jinit_JRandom().nextInt(SuperCrypt_S.jc().KEYMAX)
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(New JInteger.jinit_JInteger(random_l).toString())
        vector.add(secret)
        vector.add(New SuperCrypt.jinit_SuperCrypt(random_l).encrypt(Self.password_Password))
        Return vector
    End Method
    

    Method toHashMap:HashMap(secret:String)
        Self.password_Password = StringUtil_S.getInstance().getNonNull(Self.password_Password)
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        Local random_l:Int = New JRandom.jinit_JRandom().nextInt(SuperCrypt_S.jc().KEYMAX)
        values.put(EntryData_S.getInstance().ENCRYPTION, New JInteger.jinit_JInteger(random_l).toString())
        values.put(UserData_S.jc().SECRET, secret)
        values.put(UserData_S.jc().PASSWORD, New SuperCrypt.jinit_SuperCrypt(random_l).encrypt(Self.password_Password))
        Return values
    End Method
End Type

Type Password_S
    Global jinst:Password_S

    Function jc:Password_S()
        If jinst = Null Then
            jinst = New Password_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

