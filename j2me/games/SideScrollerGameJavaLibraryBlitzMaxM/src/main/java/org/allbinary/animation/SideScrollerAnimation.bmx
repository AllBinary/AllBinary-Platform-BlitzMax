' Generated Code Do Not Modify
' package org.allbinary.animation
' juses

Type SideScrollerAnimation Extends JObject
    

    Method jinit_SideScrollerAnimation:SideScrollerAnimation()
        Return Self
    End Method
    

    Method jump()
    End Method
    

    Method walk()
    End Method
    

    Method run()
    End Method
    

    Method crouch()
    End Method
End Type

Type SideScrollerAnimation_S
    Global jinst:SideScrollerAnimation_S

    Function jc:SideScrollerAnimation_S()
        If jinst = Null Then
            jinst = New SideScrollerAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

