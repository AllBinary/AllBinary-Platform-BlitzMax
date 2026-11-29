' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses Graphics

Type Anchor Extends JObject

    Method jinit_Anchor:Anchor()
        Return Self
    End Method
End Type

Type Anchor_S
    Global jinst:Anchor_S
    Field TOP_LEFT:Int

    Function jc:Anchor_S()
        If jinst = Null Then
            jinst = New Anchor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TOP_LEFT = Graphics_S.jc().TOP & Graphics_S.jc().LEFT
    End Method
End Type

