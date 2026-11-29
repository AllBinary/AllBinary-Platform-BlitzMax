' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.life
' juses AllBinaryLayerFactoryInterface LifeLayer AllBinaryLayer Exception

Type LifeLayerFactory Extends JObject Implements AllBinaryLayerFactoryInterface

    Method jinit_LifeLayerFactory:LifeLayerFactory()
        Return Self
    End Method
    

    Method getInstance:AllBinaryLayer()
        Return New LifeLayer.jinit_LifeLayer()
    End Method
End Type

Type LifeLayerFactory_S
    Global jinst:LifeLayerFactory_S

    Function jc:LifeLayerFactory_S()
        If jinst = Null Then
            jinst = New LifeLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

