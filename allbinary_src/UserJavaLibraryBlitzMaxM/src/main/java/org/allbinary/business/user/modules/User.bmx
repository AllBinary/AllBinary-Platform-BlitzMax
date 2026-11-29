' Generated Code Do Not Modify
' package org.allbinary.business.user.modules
' juses UserInterface LogUtil UserRole Password UserConfigurationInterface UserConfigurationInterfaceFactory StringUtil Exception RequestParams HttpServletRequest HashMap UserName UserData StringValidationUtil WeblisketSessionData EntryData UserRoleB UserRoleData StoreFrontData JBoolean LogConfigTypes LogConfigTypeFactory CommonStrings StringMaker BasicArrayListD BasicArrayList UserConfigurationDomDocumentMapping Calendar JLong StdUtil WeblisketSessionInterface Document Node

Type User Extends JObject Implements UserInterface
    Field logUtil_t:LogUtil
    Field userName_User:String
    Field prefixName_User:String
    Field firstName_User:String
    Field lastName_User:String
    Field middleName_User:String
    Field suffixName_User:String
    Field company_User:String
    Field positionAtCompany_User:String
    Field mainEmail_User:String
    Field secondaryEmail_User:String
    Field homePhone_User:String
    Field cellPhone_User:String
    Field workPhone_User:String
    Field otherContact_User:String
    Field electronicDevice_User:String
    Field fax_User:String
    Field role_User:UserRole
    Field encryption_User:String
    Field secret_User:String
    Field password_User_t:Password
    Field enable_User_f:String
    Field permissions_User:String
    Field userConfigurationInterface_User_t:UserConfigurationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_User()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_User:User()
        Self.jfields_User()
        Self.userConfigurationInterface_User_t = UserConfigurationInterfaceFactory_S.getInstance()
        Self.password_User_t = New Password.jinit_Password(StringUtil_S.getInstance().EMPTY_STRING)
        Return Self
    End Method
    

    Method jinit_User:User(request:HttpServletRequest)
        Self.jfields_User()
        Self.getFormData(New RequestParams.jinit_RequestParams(request).toHashMap())
        Self.userConfigurationInterface_User_t = UserConfigurationInterfaceFactory_S.getInstance(Self.getRole())
        Return Self
    End Method
    

    Method jinit_User:User(userHashMap:HashMap)
        Self.jfields_User()
        Self.getFormData(userHashMap)
        Self.userConfigurationInterface_User_t = UserConfigurationInterfaceFactory_S.getInstance(Self.getRole())
        Return Self
    End Method
    

    Method getFormData(userHashMap:HashMap)
        Self.userName_User = New UserName.jinit_UserName(userHashMap).get()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local passwordString:String = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().PASSWORD)))
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If stringValidationUtil_l.isEmpty(Self.userName_User) And stringValidationUtil_l.isEmpty(passwordString) Then
            Self.userName_User = stringUtil_l.getNonNull(String(userHashMap.get(WeblisketSessionData_S.jc().REMOVABLEUSERNAME)))
            passwordString = stringUtil_l.getNonNull(String(userHashMap.get(WeblisketSessionData_S.jc().REMOVABLEPASSWORD)))
        End If
        Local encryption:String = stringUtil_l.getNonNull(String(userHashMap.get(EntryData_S.getInstance().ENCRYPTION)))
        Local secret:String = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().SECRET)))
        Self.password_User_t = New Password.jinit_Password(passwordString)
        Self.prefixName_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().PREFIXNAME)))
        Self.firstName_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().FIRSTNAME)))
        Self.lastName_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().LASTNAME)))
        Self.middleName_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().MIDDLENAME)))
        Self.suffixName_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().SUFFIXNAME)))
        Self.company_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().COMPANY)))
        Self.positionAtCompany_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().POSITIONATCOMPANY)))
        Self.mainEmail_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().MAINEMAIL)))
        Self.secondaryEmail_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().SECONDARYEMAIL)))
        Self.homePhone_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().HOMEPHONE)))
        Self.cellPhone_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().CELLPHONE)))
        Self.workPhone_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().WORKPHONE)))
        Self.otherContact_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().OTHERCONTACT)))
        Self.electronicDevice_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().ELECTRONICDEVICE)))
        Self.fax_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().FAX)))
        Self.role_User = UserRoleB_S.getRole(String(userHashMap.get(UserRoleData_S.jc().NAME)))
        Self.permissions_User = stringUtil_l.getNonNull(String(userHashMap.get(UserData_S.jc().PERMISSIONS)))
        If (Not stringValidationUtil_l.isEmpty(Self.permissions_User)) And ((Self.permissions_User).Compare(StoreFrontData_S.getInstance().NAME) = 0) Then
            Self.permissions_User = stringUtil_l.getNonNull(String(userHashMap.get(StoreFrontData_S.getInstance().NAME)))
        ElseIf Self.permissions_User = Null Then
            Self.permissions_User = "No Permissions"
        End If
        Self.enable_User_f = stringUtil_l.getNonNull(String(userHashMap.get(EntryData_S.getInstance().ENABLE)))
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If (Not UserName_S.getInstance().isValid(Self.userName_User).booleanValue()) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If (Not Self.password_User_t.isValid().booleanValue()) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If (Not stringValidationUtil_l.isValidRequired(Self.firstName_User, 1, UserData_S.jc().MAXLEN)) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.lastName_User, 1, UserData_S.jc().MAXLEN)) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.mainEmail_User, 1, UserData_S.jc().MAXLEN)) Or (JR.indexOf(Self.mainEmail_User, "@") = -1) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VALIDATIONERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put("Failed to validate form", Self, commonStrings_l.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(UserName_S.getValidationInfo(Self.userName_User))
            stringBuffer.append(Self.password_User_t.getValidationInfo())
            If (Not stringValidationUtil_l.isValidRequired(Self.firstName_User, 1, UserData_S.jc().MAXLEN)) Then
                stringBuffer.append("Please enter a valid First Name.<br />")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.lastName_User, 1, UserData_S.jc().MAXLEN)) Then
                stringBuffer.append("Please enter a valid Last Name.<br />")
            End If
            If (Not stringValidationUtil_l.isValidRequired(Self.mainEmail_User, 1, UserData_S.jc().MAXLEN)) Or (JR.indexOf(Self.mainEmail_User, "@") = -1) Then
                stringBuffer.append("Please enter a valid email address.<br />")
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
        End Try
        Return ""
    End Method
    

    Method setUserName(value:String)
        Self.userName_User = value
    End Method
    

    Method setPrefixName(value:String)
        Self.prefixName_User = value
    End Method
    

    Method setFirstName(value:String)
        Self.firstName_User = value
    End Method
    

    Method setLastName(value:String)
        Self.lastName_User = value
    End Method
    

    Method setMiddleName(value:String)
        Self.middleName_User = value
    End Method
    

    Method setSuffixName(value:String)
        Self.suffixName_User = value
    End Method
    

    Method setCompany(value:String)
        Self.company_User = value
    End Method
    

    Method setPositionAtCompany(value:String)
        Self.positionAtCompany_User = value
    End Method
    

    Method setMainEmail(value:String)
        Self.mainEmail_User = value
    End Method
    

    Method setSecondaryEmail(value:String)
        Self.secondaryEmail_User = value
    End Method
    

    Method setHomePhone(value:String)
        Self.homePhone_User = value
    End Method
    

    Method setCellPhone(value:String)
        Self.cellPhone_User = value
    End Method
    

    Method setWorkPhone(value:String)
        Self.workPhone_User = value
    End Method
    

    Method setOtherContact(value:String)
        Self.otherContact_User = value
    End Method
    

    Method setElectronicContact(value:String)
        Self.electronicDevice_User = value
    End Method
    

    Method setFax(value:String)
        Self.fax_User = value
    End Method
    

    Method setRole(role:UserRole)
        Self.role_User = role
    End Method
    

    Method setPermissions(value:String)
        Self.permissions_User = value
    End Method
    

    Method setEncryption(value:String)
        Self.encryption_User = value
    End Method
    

    Method setSecret(value:String)
        Self.secret_User = value
    End Method
    

    Method setPassword(value:String)
        Self.password_User_t.set(value)
    End Method
    

    Method enable()
        Self.setEnable("Yes")
    End Method
    

    Method disable()
        Self.setEnable("No")
    End Method
    

    Method setEnable(enable:String)
        Self.enable_User_f = enable
    End Method
    

    Method getUserName:String()
        Return Self.userName_User
    End Method
    

    Method getPrefixName:String()
        Return Self.prefixName_User
    End Method
    

    Method getFirstName:String()
        Return Self.firstName_User
    End Method
    

    Method getLastName:String()
        Return Self.lastName_User
    End Method
    

    Method getMiddleName:String()
        Return Self.middleName_User
    End Method
    

    Method getSuffixName:String()
        Return Self.suffixName_User
    End Method
    

    Method getCompany:String()
        Return Self.company_User
    End Method
    

    Method getPositionAtCompany:String()
        Return Self.positionAtCompany_User
    End Method
    

    Method getMainEmail:String()
        Return Self.mainEmail_User
    End Method
    

    Method getSecondaryEmail:String()
        Return Self.secondaryEmail_User
    End Method
    

    Method getHomePhone:String()
        Return Self.homePhone_User
    End Method
    

    Method getCellPhone:String()
        Return Self.cellPhone_User
    End Method
    

    Method getWorkPhone:String()
        Return Self.workPhone_User
    End Method
    

    Method getOtherContact:String()
        Return Self.otherContact_User
    End Method
    

    Method getElectronicContact:String()
        Return Self.electronicDevice_User
    End Method
    

    Method getFax:String()
        Return Self.fax_User
    End Method
    

    Method getRole:UserRole()
        Return Self.role_User
    End Method
    

    Method getPermissions:String()
        Return Self.permissions_User
    End Method
    

    Method getEncryption:String()
        Return Self.encryption_User
    End Method
    

    Method getSecret:String()
        Return Self.secret_User
    End Method
    

    Method getPassword:String()
        Return Self.password_User_t.get()
    End Method
    

    Method toVector:BasicArrayList()
        Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        values.add(Self.userName_User)
        values.add(Self.prefixName_User)
        values.add(Self.firstName_User)
        values.add(Self.lastName_User)
        values.add(Self.middleName_User)
        values.add(Self.suffixName_User)
        values.add(Self.company_User)
        values.add(Self.positionAtCompany_User)
        values.add(Self.mainEmail_User)
        values.add(Self.secondaryEmail_User)
        values.add(Self.homePhone_User)
        values.add(Self.cellPhone_User)
        values.add(Self.workPhone_User)
        values.add(Self.otherContact_User)
        values.add(Self.electronicDevice_User)
        values.add(Self.fax_User)
        values.add(Self.getRole().toString())
        Local userConfigurationDomDocumentMapping_l:UserConfigurationDomDocumentMapping = New UserConfigurationDomDocumentMapping.jinit_UserConfigurationDomDocumentMapping(Self.getUserConfigurationInterface())
        values.add(userConfigurationDomDocumentMapping_l.toDomDocumentString())
        values.add(Self.permissions_User)
        values.addAllList(Self.password_User_t.toVector(Self.secret_User))
        values.add(Self.enable_User_f)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        values.add(time)
        values.add(time)
        Return values
    End Method
    

    Method toHashMap:HashMap()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(UserData_S.jc().USERNAME, Self.userName_User)
        values.put(UserData_S.jc().PREFIXNAME, Self.prefixName_User)
        values.put(UserData_S.jc().FIRSTNAME, Self.firstName_User)
        values.put(UserData_S.jc().LASTNAME, Self.lastName_User)
        values.put(UserData_S.jc().MIDDLENAME, Self.middleName_User)
        values.put(UserData_S.jc().SUFFIXNAME, Self.suffixName_User)
        values.put(UserData_S.jc().COMPANY, Self.company_User)
        values.put(UserData_S.jc().POSITIONATCOMPANY, Self.positionAtCompany_User)
        values.put(UserData_S.jc().MAINEMAIL, Self.mainEmail_User)
        values.put(UserData_S.jc().SECONDARYEMAIL, Self.secondaryEmail_User)
        values.put(UserData_S.jc().HOMEPHONE, Self.homePhone_User)
        values.put(UserData_S.jc().CELLPHONE, Self.cellPhone_User)
        values.put(UserData_S.jc().WORKPHONE, Self.workPhone_User)
        values.put(UserData_S.jc().OTHERCONTACT, Self.otherContact_User)
        values.put(UserData_S.jc().ELECTRONICDEVICE, Self.electronicDevice_User)
        values.put(UserData_S.jc().FAX, Self.fax_User)
        If Self.getRole() <> Null Then
            values.put(UserRoleData_S.jc().NAME, Self.getRole().toString())
        End If
        Local userConfigurationDomDocumentMapping_l:UserConfigurationDomDocumentMapping = New UserConfigurationDomDocumentMapping.jinit_UserConfigurationDomDocumentMapping(Self.getUserConfigurationInterface())
        values.put(UserData_S.jc().CONFIGURATION, userConfigurationDomDocumentMapping_l.toDomDocumentString())
        values.put(UserData_S.jc().PERMISSIONS, Self.permissions_User)
        values.putAll(Self.password_User_t.toHashMap(Self.secret_User))
        values.put(EntryData_S.getInstance().ENABLE, Self.enable_User_f)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        values.put(EntryData_S.getInstance().LASTMODIFIED, time)
        Return values
    End Method
    

    Method toPasswordHashMap:HashMap()
        Return Self.password_User_t.toHashMap(Self.secret_User)
    End Method
    

    Method validateSession(weblisketSession:WeblisketSessionInterface)
        weblisketSession.setAuthenticated()
        weblisketSession.setRole(Self.getRole())
        weblisketSession.setUserName(Self.getUserName())
    End Method
    

    Method updateSession(weblisketSession:WeblisketSessionInterface)
    End Method
    

    Method isSessionValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method getKey:Object()
        Return Self.userName_User
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method getUserConfigurationInterface:UserConfigurationInterface()
        Return Self.userConfigurationInterface_User_t
    End Method
    

    Method setUserConfigurationInterface(userConfigurationInterface_l:UserConfigurationInterface)
        Self.userConfigurationInterface_User_t = userConfigurationInterface_l
    End Method
End Type

Type User_S
    Global jinst:User_S

    Function jc:User_S()
        If jinst = Null Then
            jinst = New User_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

