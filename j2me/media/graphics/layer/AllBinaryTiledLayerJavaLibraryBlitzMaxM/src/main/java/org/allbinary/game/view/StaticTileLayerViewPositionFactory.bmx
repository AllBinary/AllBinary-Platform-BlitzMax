' Generated Code Do Not Modify
' package org.allbinary.game.view
' juses ViewPositionFactoryInterface StaticTileLayerIntoPositionViewPosition ViewPositionBase Exception

Type StaticTileLayerViewPositionFactory Extends JObject Implements ViewPositionFactoryInterface

    Method jinit_StaticTileLayerViewPositionFactory:StaticTileLayerViewPositionFactory()
        Return Self
    End Method
    

    Method getInstance:ViewPositionBase()
        Return New StaticTileLayerIntoPositionViewPosition.jinit_StaticTileLayerIntoPositionViewPosition()
    End Method
End Type

Type StaticTileLayerViewPositionFactory_S
    Global jinst:StaticTileLayerViewPositionFactory_S

    Function jc:StaticTileLayerViewPositionFactory_S()
        If jinst = Null Then
            jinst = New StaticTileLayerViewPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

