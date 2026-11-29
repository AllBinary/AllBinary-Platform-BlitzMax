' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.weapon.mine
' juses AllBinaryLayerFactoryInterface ViewPositionFactoryInterface MineLayer AllBinaryLayer Exception

Type MineLayerFactory Extends JObject Implements AllBinaryLayerFactoryInterface
    Field viewPositionFactoryInterface_MineLayerFactory_t:ViewPositionFactoryInterface
    

    Method jinit_MineLayerFactory:MineLayerFactory(viewPositionFactoryInterface_l:ViewPositionFactoryInterface)
        Self.viewPositionFactoryInterface_MineLayerFactory_t = viewPositionFactoryInterface_l
        Return Self
    End Method
    

    Method getInstance:AllBinaryLayer()
        Return New MineLayer.jinit_MineLayer(Self.viewPositionFactoryInterface_MineLayerFactory_t.getInstance())
    End Method
End Type

Type MineLayerFactory_S
    Global jinst:MineLayerFactory_S

    Function jc:MineLayerFactory_S()
        If jinst = Null Then
            jinst = New MineLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

