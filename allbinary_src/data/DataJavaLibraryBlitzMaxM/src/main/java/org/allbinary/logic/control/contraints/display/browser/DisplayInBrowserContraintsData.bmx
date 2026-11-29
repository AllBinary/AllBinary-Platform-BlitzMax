' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints.display.browser
' juses

Type DisplayInBrowserContraintsData Extends JObject
    

    Method jinit_DisplayInBrowserContraintsData:DisplayInBrowserContraintsData()
        Return Self
    End Method
End Type

Type DisplayInBrowserContraintsData_S
    Global jinst:DisplayInBrowserContraintsData_S
    Field NAME:String
    Field FRAMEABLE:String
    Field MOUNTABLE:String
    Field QUICKFRAMEABLE:String
    Field MOUNTABLELINK:String

    Function jc:DisplayInBrowserContraintsData_S()
        If jinst = Null Then
            jinst = New DisplayInBrowserContraintsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "DISPLAYBROWSERCONSTRAINTS_NAME"
        Self.FRAMEABLE = "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE"
        Self.MOUNTABLE = "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE"
        Self.QUICKFRAMEABLE = "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE"
        Self.MOUNTABLELINK = "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK"
    End Method
End Type

