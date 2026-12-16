' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses LayerPlacementType JInteger DirectionFactory

Type LayerPlacementTypeFactory Extends JObject
    Field MAP_t:LayerPlacementType
    Field LEFT:LayerPlacementType
    Field DOWN:LayerPlacementType
    Field UP:LayerPlacementType
    Field RIGHT:LayerPlacementType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerPlacementTypeFactory()
        Self.MAP_t = New LayerPlacementType.jinit_LayerPlacementType(JInteger_S.jc().MAX_VALUE)
        Self.LEFT = New LayerPlacementType.jinit_LayerPlacementType(DirectionFactory_S.getInstance().LEFT.getValue())
        Self.DOWN = New LayerPlacementType.jinit_LayerPlacementType(DirectionFactory_S.getInstance().DOWN.getValue())
        Self.UP = New LayerPlacementType.jinit_LayerPlacementType(DirectionFactory_S.getInstance().UP.getValue())
        Self.RIGHT = New LayerPlacementType.jinit_LayerPlacementType(DirectionFactory_S.getInstance().RIGHT.getValue())
    End Method

    Method jinit_LayerPlacementTypeFactory:LayerPlacementTypeFactory()
        Self.jfields_LayerPlacementTypeFactory()
        Return Self
    End Method
End Type

Type LayerPlacementTypeFactory_S
    Global jinst:LayerPlacementTypeFactory_S
    Field instance:LayerPlacementTypeFactory

    Function jc:LayerPlacementTypeFactory_S()
        If jinst = Null Then
            jinst = New LayerPlacementTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerPlacementTypeFactory.jinit_LayerPlacementTypeFactory()
    End Method
    

    Function getInstance:LayerPlacementTypeFactory()
        Return LayerPlacementTypeFactory_S.jc().instance
    End Function
End Type

