' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses IconLayer Animation Exception

Type IconLayerFactory Extends JObject

    Method jinit_IconLayerFactory:IconLayerFactory()
        Return Self
    End Method
End Type

Type IconLayerFactory_S
    Global jinst:IconLayerFactory_S

    Function jc:IconLayerFactory_S()
        If jinst = Null Then
            jinst = New IconLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:IconLayer(animationInterface:Animation, width:Int, height:Int)
        Return New IconLayer.jinit_IconLayer(animationInterface, width, height)
    End Function
End Type

