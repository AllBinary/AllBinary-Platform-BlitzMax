' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.drop
' juses BaseDropCellPositionGenerator

Type NullDropCellPositionGenerator Extends BaseDropCellPositionGenerator

    Method jinit_NullDropCellPositionGenerator:NullDropCellPositionGenerator()
        Self.jinit_BaseDropCellPositionGenerator()
        Return Self
    End Method
End Type

Type NullDropCellPositionGenerator_S
    Global jinst:NullDropCellPositionGenerator_S
    Field instance:NullDropCellPositionGenerator

    Function jc:NullDropCellPositionGenerator_S()
        If jinst = Null Then
            jinst = New NullDropCellPositionGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullDropCellPositionGenerator.jinit_NullDropCellPositionGenerator()
    End Method
    

    Function getInstance:NullDropCellPositionGenerator()
        Return NullDropCellPositionGenerator_S.jc().instance
    End Function
End Type

