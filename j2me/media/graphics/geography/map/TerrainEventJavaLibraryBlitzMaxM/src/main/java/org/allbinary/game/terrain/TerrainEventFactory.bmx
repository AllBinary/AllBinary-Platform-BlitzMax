' Generated Code Do Not Modify
' package org.allbinary.game.terrain
' juses AllBinaryEventObjectFactoryInterface TerrainEvent NullUtil AllBinaryEventObject

Type TerrainEventFactory Extends JObject Implements AllBinaryEventObjectFactoryInterface
    

    Method jinit_TerrainEventFactory:TerrainEventFactory()
        Return Self
    End Method
    

    Method getInstance:AllBinaryEventObject()
        Return New TerrainEvent.jinit_TerrainEvent(NullUtil_S.getInstance().NULL_OBJECT)
    End Method
End Type

Type TerrainEventFactory_S
    Global jinst:TerrainEventFactory_S

    Function jc:TerrainEventFactory_S()
        If jinst = Null Then
            jinst = New TerrainEventFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

