' Generated Code Do Not Modify
' package org.allbinary.emulator.device
' juses

Type TrueTypeFontUtilBase Extends JObject
    

    Method jinit_TrueTypeFontUtilBase:TrueTypeFontUtilBase(scale:Int)
        Return Self
    End Method
    

    Method getAsTextureSize:Int(textureSize:Int)
        Return -1
    End Method
    

    Method getCellSize:Int(cellSize:Int)
        Return -1
    End Method
End Type

Type TrueTypeFontUtilBase_S
    Global jinst:TrueTypeFontUtilBase_S

    Function jc:TrueTypeFontUtilBase_S()
        If jinst = Null Then
            jinst = New TrueTypeFontUtilBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

