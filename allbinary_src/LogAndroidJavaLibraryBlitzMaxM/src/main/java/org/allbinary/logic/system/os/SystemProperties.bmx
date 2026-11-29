' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses JSystem RuntimeException

Type SystemProperties Extends JObject
    Field OS_NAME_SystemProperties:String
    Field OS_ARCH_SystemProperties:String
    Field OS_VERSION_SystemProperties:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SystemProperties()
        Self.OS_NAME_SystemProperties = "os.name"
        Self.OS_ARCH_SystemProperties = "os.arch"
        Self.OS_VERSION_SystemProperties = "os.version"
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
        Throw New RuntimeException.jinit_RuntimeException()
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

