' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints.display.browser
' juses

Interface DisplayInBrowserContraintsInterface
    Method isMountable:Int()
    Method isFrameable:Int()
    Method isQuickFrameable:Int()
    Method setMountable(canBeMounted:Int)
    Method setFrameable(canBeFramed:Int)
    Method setQuickFrameable(canBeQuickFramed:Int)
    Method setMountedLink(mountedLink:String)
    Method getMountedLink:String()
End Interface

Type DisplayInBrowserContraintsInterface_S
    Global jinst:DisplayInBrowserContraintsInterface_S

    Function jc:DisplayInBrowserContraintsInterface_S()
        If jinst = Null Then
            jinst = New DisplayInBrowserContraintsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

