' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses JSystem

Type SystemProperties Extends JObject
    Field OS_NAME_SystemProperties:String
    Field OS_ARCH_SystemProperties:String
    Field OS_VERSION_SystemProperties:String
    Field USER_HOME_SystemProperties:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SystemProperties()
        Self.OS_NAME_SystemProperties = "os.name"
        Self.OS_ARCH_SystemProperties = "os.arch"
        Self.OS_VERSION_SystemProperties = "os.version"
        Self.USER_HOME_SystemProperties = "user.home"
    End Method
    

    Method jinit_SystemProperties:SystemProperties()
        Self.jfields_SystemProperties()
        Return Self
    End Method
    

    Method getName:String()
        Return JSystem_S.getProperty(Self.OS_NAME_SystemProperties)
    End Method
    

    Method getArch:String()
        Return JSystem_S.getProperty(Self.OS_ARCH_SystemProperties)
    End Method
    

    Method getVersion:String()
        Return JSystem_S.getProperty(Self.OS_VERSION_SystemProperties)
    End Method
    

    Method getUserHomePath:String()
        Return JSystem_S.getProperty(Self.USER_HOME_SystemProperties)
    End Method
End Type

Type SystemProperties_S
    Global jinst:SystemProperties_S
    Field instance:SystemProperties

    Function jc:SystemProperties_S()
        If jinst = Null Then
            jinst = New SystemProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SystemProperties.jinit_SystemProperties()
    End Method
    

    Function getInstance:SystemProperties()
        Return SystemProperties_S.jc().instance
    End Function
End Type

