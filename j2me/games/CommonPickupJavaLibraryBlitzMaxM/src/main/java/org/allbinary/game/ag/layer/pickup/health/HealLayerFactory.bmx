' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.health
' juses AllBinaryLayerFactoryInterface HealLayer AllBinaryLayer Exception

Type HealLayerFactory Extends JObject Implements AllBinaryLayerFactoryInterface

    Method jinit_HealLayerFactory:HealLayerFactory()
        Return Self
    End Method
    

    Method getInstance:AllBinaryLayer()
        Return New HealLayer.jinit_HealLayer()
    End Method
End Type

Type HealLayerFactory_S
    Global jinst:HealLayerFactory_S

    Function jc:HealLayerFactory_S()
        If jinst = Null Then
            jinst = New HealLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

