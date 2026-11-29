' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints.display.browser
' juses DisplayInBrowserContraintsInterface Node

Type DisplayInBrowserContraints Extends JObject Implements DisplayInBrowserContraintsInterface
    Field frameable_DisplayInBrowserContraints:Int
    Field mountable_DisplayInBrowserContraints:Int
    Field quickFrameable_DisplayInBrowserContraints:Int
    Field mountedLink_DisplayInBrowserContraints:String
    

    Method jinit_DisplayInBrowserContraints:DisplayInBrowserContraints(node_l:Node)
        Return Self
    End Method
    

    Method isMountable:Int()
        Return Self.mountable_DisplayInBrowserContraints
    End Method
    

    Method setMountable(mountable:Int)
        Self.mountable_DisplayInBrowserContraints = mountable
    End Method
    

    Method isFrameable:Int()
        Return Self.frameable_DisplayInBrowserContraints
    End Method
    

    Method setFrameable(frameable:Int)
        Self.frameable_DisplayInBrowserContraints = frameable
    End Method
    

    Method isQuickFrameable:Int()
        Return Self.quickFrameable_DisplayInBrowserContraints
    End Method
    

    Method setQuickFrameable(quickFrameable:Int)
        Self.quickFrameable_DisplayInBrowserContraints = quickFrameable
    End Method
    

    Method getMountedLink:String()
        Return Self.mountedLink_DisplayInBrowserContraints
    End Method
    

    Method setMountedLink(mountedLink:String)
        Self.mountedLink_DisplayInBrowserContraints = mountedLink
    End Method
End Type

Type DisplayInBrowserContraints_S
    Global jinst:DisplayInBrowserContraints_S

    Function jc:DisplayInBrowserContraints_S()
        If jinst = Null Then
            jinst = New DisplayInBrowserContraints_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

