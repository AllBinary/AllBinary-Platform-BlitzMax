' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses

Type LicenseLevelUtil Extends JObject

    Method jinit_LicenseLevelUtil:LicenseLevelUtil()
        Return Self
    End Method
    

    Method getMaxLevel:Int(maxLevel:Int, demoLevel:Int)
        Return demoLevel
    End Method
End Type

Type LicenseLevelUtil_S
    Global jinst:LicenseLevelUtil_S
    Field instance:LicenseLevelUtil

    Function jc:LicenseLevelUtil_S()
        If jinst = Null Then
            jinst = New LicenseLevelUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LicenseLevelUtil.jinit_LicenseLevelUtil()
    End Method
    

    Function getInstance:LicenseLevelUtil()
        Return LicenseLevelUtil_S.jc().instance
    End Function
End Type

