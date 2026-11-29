' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses

Type ColorLevel Extends JObject
    

    Method jinit_ColorLevel:ColorLevel()
        Return Self
    End Method
End Type

Type ColorLevel_S
    Global jinst:ColorLevel_S
    Field COLOR_MASK:Int
    Field MIN:Int
    Field AVG:Int
    Field LIGHT:Int
    Field HIGH:Int

    Function jc:ColorLevel_S()
        If jinst = Null Then
            jinst = New ColorLevel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.COLOR_MASK = $00FFFFFF
        Self.MIN = $44
        Self.AVG = $77
        Self.LIGHT = $AA
        Self.HIGH = $EE
    End Method
End Type

