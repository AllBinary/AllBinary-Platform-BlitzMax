' Generated Code Do Not Modify
' package org.allbinary.business.user
' juses TableMappingInterface ValidationInterface UserRole UserConfigurationInterface HashMap WeblisketSessionInterface JBoolean

Interface UserInterface Extends TableMappingInterface, ValidationInterface
    Method setUserName(value:String)
    Method setPrefixName(value:String)
    Method setFirstName(value:String)
    Method setLastName(value:String)
    Method setMiddleName(value:String)
    Method setSuffixName(value:String)
    Method setCompany(value:String)
    Method setPositionAtCompany(value:String)
    Method setMainEmail(value:String)
    Method setSecondaryEmail(value:String)
    Method setHomePhone(value:String)
    Method setCellPhone(value:String)
    Method setWorkPhone(value:String)
    Method setOtherContact(value:String)
    Method setElectronicContact(value:String)
    Method setFax(value:String)
    Method setRole(aRole:UserRole)
    Method setEncryption(value:String)
    Method setSecret(value:String)
    Method setPassword(value:String)
    Method setPermissions(value:String)
    Method enable()
    Method setEnable(enable:String)
    Method getUserName:String()
    Method getPrefixName:String()
    Method getFirstName:String()
    Method getLastName:String()
    Method getMiddleName:String()
    Method getSuffixName:String()
    Method getCompany:String()
    Method getPositionAtCompany:String()
    Method getMainEmail:String()
    Method getSecondaryEmail:String()
    Method getHomePhone:String()
    Method getCellPhone:String()
    Method getWorkPhone:String()
    Method getOtherContact:String()
    Method getElectronicContact:String()
    Method getFax:String()
    Method getRole:UserRole()
    Method getEncryption:String()
    Method getSecret:String()
    Method getPassword:String()
    Method getPermissions:String()
    Method getUserConfigurationInterface:UserConfigurationInterface()
    Method setUserConfigurationInterface(userConfigurationInterface_l:UserConfigurationInterface)
    Method toPasswordHashMap:HashMap()
    Method validateSession(weblisketSession:WeblisketSessionInterface)
    Method updateSession(weblisketSession:WeblisketSessionInterface)
    Method isSessionValid:JBoolean()
End Interface

Type UserInterface_S
    Global jinst:UserInterface_S

    Function jc:UserInterface_S()
        If jinst = Null Then
            jinst = New UserInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

