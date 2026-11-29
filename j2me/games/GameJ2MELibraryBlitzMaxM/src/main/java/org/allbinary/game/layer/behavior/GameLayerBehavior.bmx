' Generated Code Do Not Modify
' package org.allbinary.game.layer.behavior
' juses

Type GameLayerBehavior Extends JObject

    Method jinit_GameLayerBehavior:GameLayerBehavior()
        Return Self
    End Method
End Type

Type GameLayerBehavior_S
    Global jinst:GameLayerBehavior_S

    Function jc:GameLayerBehavior_S()
        If jinst = Null Then
            jinst = New GameLayerBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

