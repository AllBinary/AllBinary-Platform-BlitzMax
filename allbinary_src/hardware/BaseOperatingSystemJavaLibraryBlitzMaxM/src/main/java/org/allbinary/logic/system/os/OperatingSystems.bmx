' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses

Type OperatingSystems Extends JObject
    Field LINUX:String
    Field WINDOWS:String
    Field SOLARIS:String
    Field WINDOWS2000:String
    Field WINDOWS_NT:String
    Field WINDOWS_10:String
    Field WINDOWS_11:String
    Field WINDOWS_VISTA:String
    Field WINDOWS_XP:String
    Field ANDROID:String
    Field HARMONY:String
    Field unknownSpecificOSAllowed_OperatingSystems:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OperatingSystems()
        Self.LINUX = "Linux"
        Self.WINDOWS = "Windows"
        Self.SOLARIS = "Solaris"
        Self.WINDOWS2000 = "Windows 2000"
        Self.WINDOWS_NT = "Windows NT"
        Self.WINDOWS_10 = "Windows 10"
        Self.WINDOWS_11 = "Windows 11"
        Self.WINDOWS_VISTA = "Windows Vista"
        Self.WINDOWS_XP = "Windows XP"
        Self.ANDROID = Self.LINUX
        Self.HARMONY = "HarmonyOS"
        Self.unknownSpecificOSAllowed_OperatingSystems = True
    End Method
    

    Method jinit_OperatingSystems:OperatingSystems()
        Self.jfields_OperatingSystems()
        Return Self
    End Method
    

    Method isUnknownSpecificOSAllowed:Int()
        Return Self.unknownSpecificOSAllowed_OperatingSystems
    End Method
    

    Method setUnknownSpecificOSAllowed(aUnknownSpecificOSAllowed:Int)
        Self.unknownSpecificOSAllowed_OperatingSystems = aUnknownSpecificOSAllowed
    End Method
End Type

Type OperatingSystems_S
    Global jinst:OperatingSystems_S
    Field instance:OperatingSystems

    Function jc:OperatingSystems_S()
        If jinst = Null Then
            jinst = New OperatingSystems_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OperatingSystems.jinit_OperatingSystems()
    End Method
    

    Function getInstance:OperatingSystems()
        Return OperatingSystems_S.jc().instance
    End Function
End Type

