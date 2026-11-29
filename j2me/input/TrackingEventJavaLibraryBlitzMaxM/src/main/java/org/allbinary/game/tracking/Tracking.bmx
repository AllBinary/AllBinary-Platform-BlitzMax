' Generated Code Do Not Modify
' package org.allbinary.game.tracking
' juses Graphics

Type Tracking Extends JObject
    

    Method jinit_Tracking:Tracking()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
End Type

Type Tracking_S
    Global jinst:Tracking_S

    Function jc:Tracking_S()
        If jinst = Null Then
            jinst = New Tracking_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

