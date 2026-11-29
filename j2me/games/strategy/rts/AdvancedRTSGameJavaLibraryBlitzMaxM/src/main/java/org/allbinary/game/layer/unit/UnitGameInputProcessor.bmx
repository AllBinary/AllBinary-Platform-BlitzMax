' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses GameInputProcessor UnitLayer

Type UnitGameInputProcessor Extends GameInputProcessor
    Field unitLayer_t:UnitLayer
    

    Method jinit_UnitGameInputProcessor:UnitGameInputProcessor(unitLayer_l:UnitLayer)
        Self.jinit_GameInputProcessor()
        Self.unitLayer_t = unitLayer_l
        Return Self
    End Method
End Type

Type UnitGameInputProcessor_S
    Global jinst:UnitGameInputProcessor_S

    Function jc:UnitGameInputProcessor_S()
        If jinst = Null Then
            jinst = New UnitGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

